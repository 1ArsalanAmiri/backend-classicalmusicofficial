import mimetypes
import logging
import re
import time
import os
import tempfile
import zipfile
from urllib.parse import quote

from django.shortcuts import get_object_or_404
from django.db import transaction
from django.db.models import F, Count, Sum, Prefetch, OuterRef, Exists
from django.db.models.functions import Coalesce
from django.utils.decorators import method_decorator
from django.views.decorators.cache import cache_page, never_cache
from django.views.decorators.vary import vary_on_headers
from django.core.files import File
from django.utils import timezone
from django.core.files.storage import default_storage
from django.contrib.contenttypes.models import ContentType
from django.http import FileResponse, HttpResponse, StreamingHttpResponse
from django.core.cache import cache
from django.db.models.signals import post_save, post_delete
from django.dispatch import receiver

from rest_framework.permissions import AllowAny, IsAuthenticated, IsAuthenticatedOrReadOnly
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework.parsers import MultiPartParser, FormParser
from rest_framework import viewsets, filters, status, permissions
from rest_framework.decorators import action, api_view, permission_classes
from rest_framework.viewsets import ReadOnlyModelViewSet
from rest_framework_simplejwt.authentication import JWTAuthentication

from django_filters.rest_framework import DjangoFilterBackend
from drf_spectacular.utils import extend_schema, OpenApiParameter
from drf_spectacular.types import OpenApiTypes
from asgiref.sync import sync_to_async
from celery.result import AsyncResult
from celery.exceptions import TimeoutError as CeleryTimeoutError

from .models import *
from .serializers import *
from .tasks import process_album_archive_task, generate_album_zip_task
from apps.common.pagination import ClassicalMusicPagination, LandingPagination
from apps.common.filters import AlbumFilter, TrackFilter
from apps.common.permissions import user_has_stream_access, user_has_all_access, HasStreamSubscription, \
    HasAllSubscription
from apps.common.models import PublishStatus
from apps.interactions.mixins import LikableMixin, FollowableMixin, CommentableMixin
from apps.content.models import Post
from apps.content.serializers import LandingPostSerializer
from apps.videos.models import Video
from apps.videos.serializers import LandingVideoSerializer
from ..interactions.models import Comment, Like, Follow
from ..interactions.serializers import CommentSerializer, CommentCreateSerializer

logger = logging.getLogger(__name__)

DEFAULT_LANDING_LIMIT = 10
MAX_LANDING_LIMIT = 20

_DOWNLOAD_INVALID_CHARS = re.compile(r'[\\/:*?"<>|\r\n\x00-\x1f]+')


def build_track_download_filename(track):
    ext = os.path.splitext(track.audio_file.name or "")[1].lower()
    if ext not in {".mp3", ".flac", ".wav", ".m4a"}:
        ext = ext or ".mp3"

    raw_title = (track.title or "").strip()
    clean_title = _DOWNLOAD_INVALID_CHARS.sub(" ", raw_title)
    clean_title = re.sub(r"\s+", " ", clean_title).strip(" .")
    if not clean_title:
        clean_title = track.slug or f"track-{track.pk}"

    clean_title = clean_title[:180]
    return f"{clean_title}{ext}"


# ---------------------------------------------------------------------------
# Audio streaming with HTTP Range support (seek در پلیر)
# ---------------------------------------------------------------------------
AUDIO_CHUNK_SIZE = 256 * 1024
_RANGE_RE = re.compile(r"^bytes=(\d*)-(\d*)$")


def parse_byte_range(range_header, file_size):
    if not range_header or not file_size:
        return None

    match = _RANGE_RE.match(range_header.strip())
    if not match:
        return None

    first, last = match.groups()
    if first == "" and last == "":
        return None

    if first == "":  # suffix: bytes=-500 یعنی ۵۰۰ بایت آخر
        suffix = int(last)
        if suffix == 0:
            raise ValueError("unsatisfiable range")
        return max(file_size - suffix, 0), file_size - 1

    start = int(first)
    if start >= file_size:
        raise ValueError("unsatisfiable range")
    end = min(int(last), file_size - 1) if last else file_size - 1
    if end < start:
        return None
    return start, end


async def _iter_file_range(file_obj, start, length, chunk_size=AUDIO_CHUNK_SIZE):
    read = sync_to_async(file_obj.read, thread_sensitive=False)
    try:
        if start:
            try:
                await sync_to_async(file_obj.seek, thread_sensitive=False)(start)
            except (AttributeError, OSError, ValueError):
                # استوریج از seek پشتیبانی نمی‌کند؛ بایت‌های ابتدایی را می‌خوانیم و دور می‌ریزیم
                skipped = 0
                while skipped < start:
                    data = await read(min(chunk_size, start - skipped))
                    if not data:
                        return
                    skipped += len(data)

        remaining = length
        while remaining > 0:
            data = await read(min(chunk_size, remaining))
            if not data:
                break
            remaining -= len(data)
            yield data
    finally:
        try:
            await sync_to_async(file_obj.close, thread_sensitive=False)()
        except Exception:
            pass


def build_audio_range_response(request, file_name, default_content_type, disposition):
    content_type, _enc = mimetypes.guess_type(file_name)
    content_type = content_type or default_content_type

    try:
        file_size = default_storage.size(file_name)
    except Exception:
        file_size = None

    file_obj = default_storage.open(file_name, 'rb')

    if not file_size:
        # اندازه مشخص نیست؛ مثل قبل بدون Range
        response = FileResponse(file_obj, content_type=content_type)
        response['Content-Disposition'] = disposition
        return response

    byte_range = None
    if not request.headers.get('If-Range'):
        try:
            byte_range = parse_byte_range(request.headers.get('Range'), file_size)
        except ValueError:
            file_obj.close()
            response = HttpResponse(status=416)
            response['Content-Range'] = f'bytes */{file_size}'
            response['Accept-Ranges'] = 'bytes'
            return response

    if byte_range:
        start, end = byte_range
        status_code = 206
    else:
        start, end = 0, file_size - 1
        status_code = 200
    length = end - start + 1

    response = StreamingHttpResponse(
        _iter_file_range(file_obj, start, length),
        status=status_code,
        content_type=content_type,
    )
    response['Content-Length'] = str(length)
    response['Accept-Ranges'] = 'bytes'
    response['Content-Disposition'] = disposition
    if status_code == 206:
        response['Content-Range'] = f'bytes {start}-{end}/{file_size}'
    return response


class QueryParamJWTAuthentication(JWTAuthentication):
    def authenticate(self, request):
        header = self.get_header(request)
        if header is not None:
            raw_token = self.get_raw_token(header)
        else:
            raw_token = request.GET.get('token')
            if raw_token:
                raw_token = raw_token.encode('utf-8')

        if raw_token is None:
            return None

        validated_token = self.get_validated_token(raw_token)
        return self.get_user(validated_token), validated_token


class AlbumBatchUploadAPIView(APIView):
    parser_classes = (MultiPartParser, FormParser)
    permission_classes = [IsAuthenticated]

    def post(self, request, album_id):
        album = get_object_or_404(Album, id=album_id)
        archive_file = request.FILES.get('archive')

        if not archive_file:
            return Response({"error": "فایل ارسال نشده است."}, status=status.HTTP_400_BAD_REQUEST)

        ext = archive_file.name.split('.')[-1].lower()
        if ext not in ['zip', 'rar']:
            return Response({"error": "فقط فایل‌های ZIP و RAR مجاز هستند."}, status=status.HTTP_400_BAD_REQUEST)

        upload_record = AlbumArchiveUpload.objects.create(
            album=album,
            archive_file=archive_file,
            status='pending'
        )

        task = process_album_archive_task.delay(upload_record.id)

        upload_record.task_id = task.id
        upload_record.save()

        return Response({
            "message": "فایل در صف پردازش قرار گرفت.",
            "upload_id": upload_record.id,
            "task_id": task.id
        }, status=status.HTTP_202_ACCEPTED)


@method_decorator(never_cache, name='dispatch')
class ArtistViewSet(FollowableMixin, LikableMixin, ReadOnlyModelViewSet):
    queryset = Artist.objects.all()
    serializer_class = ArtistSerializer
    filter_backends = [DjangoFilterBackend, filters.SearchFilter]
    filterset_fields = ['artist_type', 'era', 'country']
    search_fields = ['name', 'nickname']
    ordering_fields = ['release_year', 'title', 'created_at']
    ordering = ['-created_at']

    album_type = AlbumType.OFFICIAL
    lookup_field = 'slug'

    def get_queryset(self):
        qs = Artist.objects.all()
        user = self.request.user
        if user.is_authenticated:
            artist_ct = ContentType.objects.get_for_model(Artist)
            followed_subquery = Follow.objects.filter(
                user=user,
                content_type=artist_ct,
                object_id=OuterRef('pk')
            )
            qs = qs.annotate(is_followed=Exists(followed_subquery))
        return qs

    def get_permissions(self):
        if self.action in ['list', 'retrieve']:
            return [AllowAny()]
        elif self.action == 'comments':
            if self.request.method == 'POST':
                return [IsAuthenticated()]
            return [AllowAny()]
        elif self.action in ['like', 'unlike']:
            return [IsAuthenticated()]
        return [IsAuthenticated()]


@method_decorator(never_cache, name='dispatch')
class AlbumViewSet(CommentableMixin, LikableMixin, viewsets.ModelViewSet):
    pagination_class = ClassicalMusicPagination
    filter_backends = [DjangoFilterBackend, filters.SearchFilter, filters.OrderingFilter]
    filterset_class = AlbumFilter
    search_fields = ['title', 'main_artists__name', 'main_artists__nickname', 'credits__artist__name',
                     'credits__artist__nickname']

    ordering_fields = ['release_year', 'title', 'created_at']
    ordering = ['-created_at']

    lookup_field = 'slug'
    album_type = AlbumType.OFFICIAL

    def get_permissions(self):
        if self.action in ['list', 'retrieve']:
            return [AllowAny()]
        elif self.action == 'manage_comments':
            if self.request.method == 'POST':
                return [IsAuthenticated()]
            return [AllowAny()]
        elif self.action == 'like_toggle':
            return [IsAuthenticated()]
        return [IsAuthenticated()]

    def get_queryset(self):
        qs = Album.objects.filter(status=PublishStatus.PUBLISHED).select_related('label').prefetch_related(
            'main_artists',
            Prefetch(
                'tracks',
                queryset=Track.objects.filter(status=PublishStatus.PUBLISHED).prefetch_related('artists')
            )
        ).annotate(
            annotated_total_tracks=Count("tracks", distinct=True),
            annotated_total_duration_ms=Coalesce(Sum("tracks__duration_ms"), 0)
        )

        user = self.request.user
        if user.is_authenticated:
            album_ct = ContentType.objects.get_for_model(Album)
            liked_subquery = Like.objects.filter(
                user=user,
                content_type=album_ct,
                object_id=OuterRef('pk')
            )
            qs = qs.annotate(is_liked=Exists(liked_subquery))

        if getattr(self, 'action', None) != 'download_zip':
            qs = qs.filter(album_type=self.album_type)

        return qs

    def get_serializer_context(self):
        context = super().get_serializer_context()
        request = self.request
        if request and request.user.is_authenticated:
            context["has_stream_access"] = user_has_stream_access(request.user)
            context["has_download_access"] = user_has_all_access(request.user)
        else:
            context["has_stream_access"] = False
            context["has_download_access"] = False
        return context

    def get_serializer_class(self):
        if self.action == 'list':
            return AlbumListSerializer
        return AlbumDetailSerializer

    @method_decorator(cache_page(60 * 15))
    def list(self, request, *args, **kwargs):
        return super().list(request, *args, **kwargs)

    @method_decorator(cache_page(60 * 30))
    @method_decorator(vary_on_headers('Authorization', 'Cookie'))
    def retrieve(self, request, *args, **kwargs):
        return super().retrieve(request, *args, **kwargs)

    ZIP_WAIT_TIMEOUT = 30  # ثانیه؛ حداکثر مدتی که درخواست منتظر ساخت زیپ می‌ماند
    ZIP_POLL_INTERVAL = 1  # ثانیه
    ZIP_STALE_AFTER = 60  # ثانیه؛ رکورد PENDING/PROCESSING قدیمی‌تر از این گیرکرده حساب می‌شود
    ZIP_RETRY_AFTER = 5  # ثانیه؛ برای هدر Retry-After در پاسخ 202

    _ZIP_ACTIVE_STATUSES = (
        AlbumZipExport.StatusChoices.PENDING,
        AlbumZipExport.StatusChoices.PROCESSING,
    )

    def _serve_zip_file(self, album, zip_export):

        try:
            file_obj = default_storage.open(zip_export.zip_file.name, 'rb')
        except Exception:
            logger.exception("Cannot open album zip %s for album %s", zip_export.zip_file.name, album.id)
            return None

        response = FileResponse(
            file_obj,
            as_attachment=True,
            filename=album.get_zip_filename(),
            content_type='application/zip',
        )
        response['Cache-Control'] = 'no-store'
        return response

    def _is_zip_export_stale(self, zip_export):
        return (timezone.now() - zip_export.created_at).total_seconds() > self.ZIP_STALE_AFTER

    def _get_or_start_zip_export(self, album):
        with transaction.atomic():
            Album._base_manager.select_for_update().get(pk=album.pk)

            zip_export = album.zip_exports.order_by('-id').first()
            if zip_export:
                if zip_export.status == AlbumZipExport.StatusChoices.COMPLETED and zip_export.zip_file:
                    return zip_export
                if (zip_export.status in self._ZIP_ACTIVE_STATUSES
                        and not self._is_zip_export_stale(zip_export)):
                    return zip_export  # تسک در حال اجراست؛ فقط منتظرش می‌مانیم

            # آخرین رکورد FAILED / گیرکرده / بدون فایل است -> رکورد و تسک جدید
            zip_export = AlbumZipExport.objects.create(
                album=album, status=AlbumZipExport.StatusChoices.PENDING
            )
            export_id = zip_export.pk

            def _enqueue():
                try:
                    generate_album_zip_task.delay(album.id, export_id)
                except Exception:
                    logger.exception("Could not enqueue generate_album_zip_task for album %s", album.id)
                    AlbumZipExport.objects.filter(pk=export_id).update(
                        status=AlbumZipExport.StatusChoices.FAILED
                    )

            transaction.on_commit(_enqueue)
            return zip_export

    def _wait_for_zip_export(self, zip_export_id):

        deadline = time.monotonic() + self.ZIP_WAIT_TIMEOUT
        while True:
            zip_export = AlbumZipExport.objects.filter(pk=zip_export_id).first()
            if zip_export is None:
                return None
            if zip_export.status in (AlbumZipExport.StatusChoices.COMPLETED,
                                     AlbumZipExport.StatusChoices.FAILED):
                return zip_export
            if time.monotonic() >= deadline:
                return zip_export
            time.sleep(self.ZIP_POLL_INTERVAL)

    def _zip_processing_response(self):
        response = Response(
            {
                "detail": "فایل ZIP در حال آماده‌سازی است. لطفاً چند لحظه دیگر مجدداً تلاش کنید.",
                "status": "PROCESSING",
            },
            status=status.HTTP_202_ACCEPTED,
        )
        response['Retry-After'] = str(self.ZIP_RETRY_AFTER)
        return response

    @action(
        detail=True,
        methods=['get'],
        url_path='download-zip',
        permission_classes=[IsAuthenticated],
        authentication_classes=[QueryParamJWTAuthentication],
    )
    def download_zip(self, request, slug=None):
        album = self.get_object()

        # بررسی اشتراک و دسترسی کاربر
        if not user_has_all_access(request.user):
            return Response(
                {"detail": "شما اشتراک فعال برای دانلود این آلبوم را ندارید."},
                status=status.HTTP_403_FORBIDDEN
            )

        for _attempt in range(2):
            zip_export = self._get_or_start_zip_export(album)

            if zip_export.status != AlbumZipExport.StatusChoices.COMPLETED:
                zip_export = self._wait_for_zip_export(zip_export.pk)

                if zip_export is None:
                    return self._zip_processing_response()

                if zip_export.status == AlbumZipExport.StatusChoices.FAILED:
                    logger.error("Album zip export %s failed for album_id=%s", zip_export.pk, album.id)
                    return Response(
                        {"detail": "در ساخت فایل ZIP خطایی رخ داد. لطفاً دوباره تلاش کنید.", "status": "FAILED"},
                        status=status.HTTP_500_INTERNAL_SERVER_ERROR
                    )

                if zip_export.status != AlbumZipExport.StatusChoices.COMPLETED or not zip_export.zip_file:
                    return self._zip_processing_response()

            response = self._serve_zip_file(album, zip_export)
            if response is not None:
                return response

            # فایل روی storage پیدا نشد -> رکورد خراب را حذف کن و دوباره بساز
            AlbumZipExport.objects.filter(pk=zip_export.pk).delete()

        return Response(
            {"detail": "فایل ZIP در دسترس نیست. لطفاً دوباره تلاش کنید.", "status": "FAILED"},
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )


@method_decorator(never_cache, name='dispatch')
class TrackViewSet(LikableMixin, ReadOnlyModelViewSet):
    pagination_class = ClassicalMusicPagination
    filter_backends = [DjangoFilterBackend, filters.SearchFilter, filters.OrderingFilter]
    filterset_class = TrackFilter
    queryset = Track.objects.filter(status=PublishStatus.PUBLISHED).select_related('album').prefetch_related('artists',
                                                                                                             Prefetch(
                                                                                                                 'album__main_artists',
                                                                                                                 queryset=Artist.objects.all()))
    serializer_class = TrackSerializer
    filterset_fields = ['instrument', 'album__slug']
    search_fields = ['title', 'artists__name', 'artists__nickname']
    ordering_fields = ['track_number', 'release_date']
    lookup_field = 'slug'

    def get_permissions(self):
        if self.action in ['list', 'retrieve', 'singles', 'chosen']:
            return [AllowAny()]

        if self.action in ['stream', 'download', 'record_play', 'like_toggle']:
            return [IsAuthenticated()]

        # پیش‌فرض برای هر اکشن دیگری
        return [IsAuthenticated()]

    def get_queryset(self):
        qs = super().get_queryset()
        user = self.request.user
        if user.is_authenticated:
            track_ct = ContentType.objects.get_for_model(Track)
            liked_subquery = Like.objects.filter(
                user=user,
                content_type=track_ct,
                object_id=OuterRef('pk')
            )
            qs = qs.annotate(is_liked=Exists(liked_subquery))
        return qs

    def get_serializer_context(self):
        context = super().get_serializer_context()
        request = self.request
        if request and request.user.is_authenticated:
            context["has_stream_access"] = user_has_stream_access(request.user)
            context["has_download_access"] = user_has_all_access(request.user)
        else:
            context["has_stream_access"] = False
            context["has_download_access"] = False
        return context

    @extend_schema(parameters=[
        OpenApiParameter(name='page', description='شماره صفحه', required=False, type=OpenApiTypes.INT,
                         location=OpenApiParameter.QUERY),
        OpenApiParameter(name='search', description='جستجو در عنوان، خواننده و آهنگساز', required=False,
                         type=OpenApiTypes.STR, location=OpenApiParameter.QUERY),
        OpenApiParameter(name='instrument', description='فیلتر بر اساس ساز', required=False, type=OpenApiTypes.STR,
                         location=OpenApiParameter.QUERY),
    ])
    @action(detail=False, methods=['get'], url_path='singles')
    def singles(self, request):
        queryset = Track.objects.filter(
            status=PublishStatus.PUBLISHED,
            album__isnull=True
        ).select_related('instrument').prefetch_related('artists')

        filtered_queryset = self.filter_queryset(queryset)

        page = self.paginate_queryset(filtered_queryset)
        if page is not None:
            serializer = self.get_serializer(page, many=True)
            return self.get_paginated_response(serializer.data)

        serializer = self.get_serializer(filtered_queryset, many=True)
        return Response(serializer.data)

    @action(detail=True, methods=['get'], permission_classes=[IsAuthenticated],
            authentication_classes=[QueryParamJWTAuthentication], url_path='stream')
    def stream(self, request, slug=None):
        track = self.get_object()
        if not track.audio_file:
            return Response({"detail": "فایل صوتی یافت نشد."}, status=status.HTTP_404_NOT_FOUND)
        if not user_has_stream_access(request.user):
            return Response({"detail": "شما اشتراک فعال برای پخش این آهنگ را ندارید."},
                            status=status.HTTP_403_FORBIDDEN)

        safe_filename = os.path.basename(track.audio_file.name)
        return build_audio_range_response(
            request,
            track.audio_file.name,
            default_content_type='audio/mpeg',
            disposition=f'inline; filename="{quote(safe_filename)}"',
        )

    @action(detail=True, methods=['get'], permission_classes=[IsAuthenticated],
            authentication_classes=[QueryParamJWTAuthentication], url_path='download')
    def download(self, request, slug=None):
        track = self.get_object()
        if not track.audio_file:
            return Response({"detail": "فایل صوتی یافت نشد."}, status=status.HTTP_404_NOT_FOUND)
        if not user_has_all_access(request.user):
            return Response({"detail": "شما اشتراک فعال برای دانلود این آهنگ را ندارید."},
                            status=status.HTTP_403_FORBIDDEN)

        download_filename = build_track_download_filename(track)
        encoded_filename = quote(download_filename)
        disposition = f'attachment; filename="{encoded_filename}"; filename*=UTF-8\'\'{encoded_filename}'

        return build_audio_range_response(
            request,
            track.audio_file.name,
            default_content_type='application/octet-stream',
            disposition=disposition,
        )

    @action(detail=False, methods=["get"], url_path="chosen")
    def chosen(self, request):
        queryset = self.filter_queryset(
            self.get_queryset().filter(is_chosen=True)
        )

        page = self.paginate_queryset(queryset)
        if page is not None:
            serializer = self.get_serializer(page, many=True)
            return self.get_paginated_response(serializer.data)

        serializer = self.get_serializer(queryset, many=True)
        return Response(serializer.data)

    @action(detail=True, methods=['post'], permission_classes=[IsAuthenticated], url_path='record-play')
    def record_play(self, request, slug=None):
        track = self.get_object()
        Track.objects.filter(id=track.id).update(play_count=F('play_count') + 1)

        history, created = PlayHistory.objects.get_or_create(
            user=request.user,
            track=track,
            defaults={'last_played_at': timezone.now(), 'play_count': 1}
        )
        if not created:
            PlayHistory.objects.filter(id=history.id).update(
                play_count=F('play_count') + 1,
                last_played_at=timezone.now()
            )
        return Response({"message": "پخش با موفقیت ثبت شد."}, status=status.HTTP_200_OK)


class GenreViewSet(viewsets.ReadOnlyModelViewSet):
    serializer_class = GenreSerializer
    lookup_field = 'slug'

    def get_queryset(self):
        return Genre.objects.annotate(
            track_count=Count('tracks')
        ).order_by('-track_count', 'name')

    @method_decorator(cache_page(60 * 60 * 24))
    def list(self, request, *args, **kwargs):
        return super().list(request, *args, **kwargs)

    @method_decorator(cache_page(60 * 60 * 24))
    def retrieve(self, request, *args, **kwargs):
        return super().retrieve(request, *args, **kwargs)


class InstrumentViewSet(viewsets.ReadOnlyModelViewSet):
    serializer_class = InstrumentSerializer
    lookup_field = 'slug'

    def get_queryset(self):
        return Instrument.objects.annotate(
            track_count=Count('tracks')
        ).order_by('-track_count', 'name')

    @method_decorator(cache_page(60 * 60 * 24))
    def list(self, request, *args, **kwargs):
        return super().list(request, *args, **kwargs)

    @method_decorator(cache_page(60 * 60 * 24))
    def retrieve(self, request, *args, **kwargs):
        return super().retrieve(request, *args, **kwargs)


class EraListView(APIView):
    @method_decorator(cache_page(60 * 60 * 24 * 7))
    def get(self, request):
        eras = [
            {
                "id": key,
                "name": label
            }
            for key, label in EraChoices.choices
        ]
        return Response(eras)


@method_decorator(never_cache, name='dispatch')
class LabelViewSet(FollowableMixin, LikableMixin, viewsets.ReadOnlyModelViewSet):
    lookup_field = 'slug'

    def get_permissions(self):
        if self.action in ['list', 'retrieve']:
            return [AllowAny()]
        return [IsAuthenticated()]

    def get_queryset(self):
        queryset = Label.objects.all()

        user = self.request.user
        if user.is_authenticated:
            label_ct = ContentType.objects.get_for_model(Label)
            followed_subquery = Follow.objects.filter(
                user=user,
                content_type=label_ct,
                object_id=OuterRef('pk')
            )
            queryset = queryset.annotate(is_followed=Exists(followed_subquery))

        if self.action == 'retrieve':
            queryset = queryset.annotate(
                albums_count=Count('albums_by_label', distinct=True),
                tracks_count=Count('tracks', distinct=True)
            ).prefetch_related(
                Prefetch(
                    'albums_by_label',
                    queryset=Album.objects.filter(
                        status=PublishStatus.PUBLISHED,
                        album_type=AlbumType.OFFICIAL
                    ).annotate(
                        annotated_total_tracks=Count('tracks')
                    )
                ),
                Prefetch(
                    'tracks',
                    queryset=Track.objects.filter(
                        status=PublishStatus.PUBLISHED,
                        album__isnull=True
                    ).select_related('album', 'instrument').prefetch_related('artists'),
                    to_attr='prefetched_singles'
                )
            )
        return queryset

    def get_serializer_class(self):
        if self.action == 'retrieve':
            return LabelDetailSerializer
        return LabelListSerializer

    def get_serializer_context(self):
        context = super().get_serializer_context()
        request = self.request
        if request and request.user.is_authenticated:
            context["has_stream_access"] = user_has_stream_access(request.user)
            context["has_download_access"] = user_has_all_access(request.user)
        else:
            context["has_stream_access"] = False
            context["has_download_access"] = False
        return context


class GenreDetailWithContentAPIView(APIView):
    permission_classes = [AllowAny]

    def get(self, request, slug, *args, **kwargs):
        genre = get_object_or_404(Genre, slug=slug)
        limit = int(request.query_params.get('limit', 20))

        albums = Album.objects.filter(
            tracks__genre=genre,
            status=PublishStatus.PUBLISHED,
            album_type=AlbumType.OFFICIAL
        ).distinct().annotate(
            annotated_total_tracks=Count('tracks')
        ).order_by('-release_year')[:limit]

        single_tracks = Track.objects.filter(
            genre=genre,
            album__isnull=True,
            status=PublishStatus.PUBLISHED
        ).select_related('instrument').prefetch_related('artists').order_by('-release_date')[:limit]

        context = {
            'request': request,
            'has_stream_access': user_has_stream_access(request.user) if request.user.is_authenticated else False,
            'has_download_access': user_has_all_access(request.user) if request.user.is_authenticated else False,
        }

        return Response({
            "genre": GenreSerializer(genre, context=context).data,
            "albums": AlbumListSerializer(albums, many=True, context=context).data,
            "single_tracks": TrackSerializer(single_tracks, many=True, context=context).data
        }, status=status.HTTP_200_OK)


class InstrumentDetailWithContentAPIView(APIView):
    permission_classes = [AllowAny]

    def get(self, request, slug, *args, **kwargs):
        instrument = get_object_or_404(Instrument, slug=slug)
        limit = int(request.query_params.get('limit', 20))

        albums = Album.objects.filter(
            tracks__instrument=instrument,
            status=PublishStatus.PUBLISHED,
            album_type=AlbumType.OFFICIAL
        ).distinct().annotate(
            annotated_total_tracks=Count('tracks')
        ).order_by('-release_year')[:limit]

        single_tracks = Track.objects.filter(
            instrument=instrument,
            album__isnull=True,
            status=PublishStatus.PUBLISHED
        ).select_related('genre').prefetch_related('artists').order_by('-release_date')[:limit]

        context = {
            'request': request,
            'has_stream_access': user_has_stream_access(request.user) if request.user.is_authenticated else False,
            'has_download_access': user_has_all_access(request.user) if request.user.is_authenticated else False,
        }

        return Response({
            "instrument": InstrumentSerializer(instrument, context=context).data,
            "albums": AlbumListSerializer(albums, many=True, context=context).data,
            "single_tracks": TrackSerializer(single_tracks, many=True, context=context).data
        }, status=status.HTTP_200_OK)


@method_decorator(never_cache, name='dispatch')
class EditorialPlaylistViewSet(AlbumViewSet):
    album_type = AlbumType.EDITORIAL_PLAYLIST


class LandingPageView(APIView):
    permission_classes = [AllowAny]

    @extend_schema(
        summary="Landing Page — Latest Content",
        parameters=[
            OpenApiParameter(
                name='limit',
                description=f'هر بخش چند آیتم برگردونه (پیش‌فرض {DEFAULT_LANDING_LIMIT}، حداکثر {MAX_LANDING_LIMIT})',
                required=False,
                type=OpenApiTypes.INT,
                location=OpenApiParameter.QUERY,
            ),
        ],
        tags=['Landing'],
    )
    def get(self, request):
        try:
            limit = int(request.query_params.get('limit', DEFAULT_LANDING_LIMIT))
            limit = max(1, min(limit, MAX_LANDING_LIMIT))
        except ValueError:
            limit = DEFAULT_LANDING_LIMIT

        context = {'request': request}

        albums = Album.objects.filter(
            status=PublishStatus.PUBLISHED,
            album_type=AlbumType.OFFICIAL,
        ).prefetch_related('main_artists').order_by('-created_at')[:limit]

        editorial_playlists = Album.objects.filter(
            status=PublishStatus.PUBLISHED,
            album_type=AlbumType.EDITORIAL_PLAYLIST,
        ).prefetch_related('main_artists').order_by('-created_at')[:limit]

        articles = Post.objects.filter(
            is_published=True,
        ).order_by('-created_at')[:limit]

        videos = Video.objects.filter(
            status=PublishStatus.PUBLISHED,
        ).prefetch_related('artists').order_by('-created_at')[:limit]

        has_stream = user_has_stream_access(request.user) if request.user.is_authenticated else False
        has_all = user_has_all_access(request.user) if request.user.is_authenticated else False

        video_context = {
            **context,
            'has_stream_access': has_stream,
            'has_all_access': has_all
        }

        videos_data = LandingVideoSerializer(videos, many=True, context=video_context).data

        return Response({
            "albums": LandingAlbumSerializer(albums, many=True, context=context).data,
            "editorial_playlists": LandingAlbumSerializer(editorial_playlists, many=True, context=context).data,
            "videos": videos_data,
            "articles": LandingPostSerializer(articles, many=True, context=context).data,
        })


@sync_to_async
def get_album_and_tracks(album_slug):
    album = get_object_or_404(Album, slug=album_slug)
    tracks = list(album.tracks.select_related())
    return album, tracks


@receiver([post_save, post_delete], sender=Album)
@receiver([post_save, post_delete], sender=Track)
def invalidate_music_api_cache(sender, instance, **kwargs):
    cache.clear()