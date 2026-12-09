import hashlib
from django.core.cache import cache
from django.contrib.postgres.search import SearchQuery, SearchRank, TrigramSimilarity
from django.db.models import Q, Value
from django.db.models.functions import Greatest, Coalesce
from rest_framework import generics
from rest_framework.exceptions import ValidationError
from rest_framework.pagination import PageNumberPagination
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework.views import APIView
from drf_spectacular.utils import extend_schema, OpenApiParameter
from drf_spectacular.types import OpenApiTypes

from apps.music.models import Track, Album, Artist, AlbumType
from apps.music.serializers import TrackSerializer, LandingAlbumSerializer, ArtistBasicSerializer
from apps.videos.models import Video
from apps.videos.serializers import LandingVideoSerializer
from apps.content.models import Post
from apps.content.serializers import LandingPostSerializer
from apps.common.models import PublishStatus
from apps.subscriptions.services import user_has_stream_access, user_has_all_access

MIN_QUERY_LENGTH = 3
DEFAULT_GLOBAL_LIMIT = 5
MAX_GLOBAL_LIMIT = 20
RANK_THRESHOLD = 0.05
ARTIST_FANOUT_CAP = 25
SEARCH_CACHE_TTL = 180  # ۳ دقیقه

SINGLE_CATEGORIES = ('album', 'playlist', 'track', 'video', 'article', 'artist')


def get_similarity_threshold(query: str) -> float:
    length = len(query)
    if length <= 4:
        return 0.2
    if length <= 6:
        return 0.25
    return 0.3


class SearchResultsPagination(PageNumberPagination):
    page_size = 20
    page_size_query_param = 'page_size'
    max_page_size = 100


class BaseSearchMixin:

    def _validate_query(self, query):
        if len(query) < MIN_QUERY_LENGTH:
            raise ValidationError({'q': f'عبارت جستجو باید حداقل {MIN_QUERY_LENGTH} کاراکتر باشد.'})

    def _matched_artist_ids(self, query):
        threshold = get_similarity_threshold(query)
        # ابتدا با icontains کاندیدها را محدود می‌کنیم تا trigram روی کل جدول اسکن نکند
        qs = Artist.objects.filter(
            Q(name__icontains=query) | Q(nickname__icontains=query)
        )
        ids = list(qs.values_list('id', flat=True)[:ARTIST_FANOUT_CAP])
        if len(ids) >= ARTIST_FANOUT_CAP:
            return ids

        extra_ids = list(
            Artist.objects.exclude(id__in=ids)
            .annotate(
                similarity=Greatest(
                    TrigramSimilarity('name', query),
                    Coalesce(TrigramSimilarity('nickname', query), Value(0.0)),
                )
            )
            .filter(similarity__gt=threshold)
            .order_by('-similarity')
            .values_list('id', flat=True)[:ARTIST_FANOUT_CAP - len(ids)]
        )
        return ids + extra_ids

    def _serializer_class_for(self, category):
        return {
            'track': TrackSerializer,
            'album': LandingAlbumSerializer,
            'playlist': LandingAlbumSerializer,
            'video': LandingVideoSerializer,
            'article': LandingPostSerializer,
            'artist': ArtistBasicSerializer,
        }[category]

    def _context_for(self, request, category):
        context = {'request': request}

        if category == 'track':
            if request.user.is_authenticated:
                context['has_stream_access'] = user_has_stream_access(request.user)
                context['has_download_access'] = user_has_all_access(request.user)
            else:
                context['has_stream_access'] = False
                context['has_download_access'] = False

        elif category == 'video':
            if request.user.is_authenticated:
                context['has_all_access'] = user_has_all_access(request.user)
            else:
                context['has_all_access'] = False

        return context

    def _build_queryset(self, query, category, matched_artist_ids=None, limit=None):
        search_query = SearchQuery(query, config='simple', search_type='websearch')
        artist_ids = matched_artist_ids or []

        if category in ('album', 'playlist'):
            album_type = AlbumType.OFFICIAL if category == 'album' else AlbumType.EDITORIAL_PLAYLIST
            q_filter = Q(title__icontains=query) | Q(search_vector=search_query)
            if artist_ids:
                q_filter |= Q(main_artists__id__in=artist_ids)

            qs = (
                Album.objects.filter(
                    status=PublishStatus.PUBLISHED,
                    album_type=album_type,
                )
                .prefetch_related('main_artists')
                .annotate(rank=Coalesce(SearchRank('search_vector', search_query), Value(0.0)))
                .filter(q_filter)
                .order_by('-rank', '-id')
                .distinct()
            )
            return qs[:limit] if limit else qs

        if category == 'track':
            base_qs = (
                Track.objects.filter(status=PublishStatus.PUBLISHED)
                .select_related('album')
                .prefetch_related('artists', 'album__main_artists')
            )

            if not limit:
                direct_q = Q(title__icontains=query)
                if artist_ids:
                    direct_q |= (
                            Q(artists__id__in=artist_ids)
                            | Q(album__main_artists__id__in=artist_ids)
                    )
                return list(base_qs.filter(direct_q).order_by('-id').distinct())

            collected = []
            seen_ids = set()

            # ۱) اگر آرتیست مچ شده، مستقیماً از جداول واسط IDها را بکش (بسیار سریع)
            if artist_ids:
                artist_track_ids = list(
                    Track.objects.filter(
                        Q(status=PublishStatus.PUBLISHED)
                        & (
                                Q(artists__id__in=artist_ids)
                                | Q(album__main_artists__id__in=artist_ids)
                        )
                    )
                    .values_list('id', flat=True)
                    .order_by('-id')[:limit]
                )
                if artist_track_ids:
                    for t in base_qs.filter(id__in=artist_track_ids).order_by('-id'):
                        if t.id not in seen_ids and len(collected) < limit:
                            collected.append(t)
                            seen_ids.add(t.id)

            # ۲) اگر هنوز به limit نرسیدیم، عنوان ترک را جستجو کن
            if len(collected) < limit:
                title_qs = (
                    base_qs.filter(title__icontains=query)
                    .exclude(id__in=seen_ids)
                    .order_by('-id')[: limit - len(collected)]
                )
                for t in title_qs:
                    if t.id not in seen_ids and len(collected) < limit:
                        collected.append(t)
                        seen_ids.add(t.id)

            # ۳) در صورت نیاز از search_vector تکمیل کن
            if len(collected) < limit:
                extra_qs = (
                    base_qs.filter(search_vector=search_query)
                    .exclude(id__in=seen_ids)
                    .annotate(rank=SearchRank('search_vector', search_query))
                    .order_by('-rank', '-id')[: limit - len(collected)]
                )
                for t in extra_qs:
                    if t.id not in seen_ids and len(collected) < limit:
                        collected.append(t)
                        seen_ids.add(t.id)

            return collected

        if category == 'video':
            qs = (
                Video.objects.filter(status=PublishStatus.PUBLISHED)
                .prefetch_related('artists')
                .filter(title__icontains=query)
                .order_by('-id')
            )
            return qs[:limit] if limit else qs

        if category == 'artist':
            threshold = get_similarity_threshold(query)
            qs = (
                Artist.objects.annotate(
                    similarity=Greatest(
                        TrigramSimilarity('name', query),
                        Coalesce(TrigramSimilarity('nickname', query), Value(0.0)),
                    )
                )
                .filter(
                    Q(name__icontains=query)
                    | Q(nickname__icontains=query)
                    | Q(similarity__gt=threshold)
                )
                .order_by('-similarity', '-id')
            )
            return qs[:limit] if limit else qs

        qs = Post.objects.filter(
            is_published=True,
            title__icontains=query,
        ).order_by('-created_at')
        return qs[:limit] if limit else qs


class GlobalSearchView(BaseSearchMixin, APIView):
    permission_classes = [AllowAny]

    def _get_limit(self, request):
        try:
            limit = int(request.query_params.get('limit', DEFAULT_GLOBAL_LIMIT))
        except ValueError:
            limit = DEFAULT_GLOBAL_LIMIT
        return max(1, min(limit, MAX_GLOBAL_LIMIT))

    @extend_schema(
        summary="Global Search",
        parameters=[
            OpenApiParameter(
                name='q', description=f'عبارت جستجو (حداقل {MIN_QUERY_LENGTH} کاراکتر)', required=True,
                type=OpenApiTypes.STR, location=OpenApiParameter.QUERY,
            ),
            OpenApiParameter(
                name='limit',
                required=False, type=OpenApiTypes.INT, location=OpenApiParameter.QUERY,
            ),
        ],
        tags=['Search'],
    )
    def get(self, request):
        query = request.query_params.get('q', '').strip().lower()
        self._validate_query(query)

        limit = self._get_limit(request)
        auth_tag = 'auth' if request.user.is_authenticated else 'anon'
        cache_key = 'global_search:' + hashlib.md5(
            f"{query}:{limit}:{auth_tag}".encode('utf-8')
        ).hexdigest()

        cached = cache.get(cache_key)
        if cached is not None:
            return Response({'query': query, 'results': cached})

        matched_artist_ids = self._matched_artist_ids(query)

        results = {}
        for category in SINGLE_CATEGORIES:
            qs = list(self._build_queryset(query, category, matched_artist_ids, limit=limit))
            serializer_class = self._serializer_class_for(category)
            context = self._context_for(request, category)
            results[category] = serializer_class(qs, many=True, context=context).data

        cache.set(cache_key, results, SEARCH_CACHE_TTL)
        return Response({'query': query, 'results': results})


class CategorySearchView(BaseSearchMixin, generics.ListAPIView):
    pagination_class = SearchResultsPagination
    permission_classes = [AllowAny]
    filter_backends = []

    def _get_query_and_category(self):
        query = self.request.query_params.get('q', '').strip().lower()
        category = self.request.query_params.get('type', '').strip().lower()
        return query, category

    @extend_schema(
        summary="Category Search",
        parameters=[
            OpenApiParameter(
                name='q', description=f'عبارت جستجو (حداقل {MIN_QUERY_LENGTH} کاراکتر)', required=True,
                type=OpenApiTypes.STR, location=OpenApiParameter.QUERY,
            ),
            OpenApiParameter(
                name='type', description=f"دسته: {' | '.join(SINGLE_CATEGORIES)}", required=True,
                type=OpenApiTypes.STR, location=OpenApiParameter.QUERY,
            ),
            OpenApiParameter(
                name='page', required=False, type=OpenApiTypes.INT, location=OpenApiParameter.QUERY,
            ),
            OpenApiParameter(
                name='page_size', required=False,
                type=OpenApiTypes.INT, location=OpenApiParameter.QUERY,
            ),
        ],
        tags=['Search'],
    )
    def get(self, request, *args, **kwargs):
        query, category = self._get_query_and_category()

        if category not in SINGLE_CATEGORIES:
            raise ValidationError({
                'type': f"مقدار type باید یکی از این‌ها باشه: {', '.join(SINGLE_CATEGORIES)}"
            })
        self._validate_query(query)

        return self.list(request, *args, **kwargs)

    def get_serializer_class(self):
        _, category = self._get_query_and_category()
        return self._serializer_class_for(category)

    def get_serializer_context(self):
        context = super().get_serializer_context()
        _, category = self._get_query_and_category()
        context.update(self._context_for(self.request, category))
        return context

    def get_queryset(self):
        query, category = self._get_query_and_category()
        matched_artist_ids = self._matched_artist_ids(query) if category in ('album', 'playlist', 'track') else None
        return self._build_queryset(query, category, matched_artist_ids)