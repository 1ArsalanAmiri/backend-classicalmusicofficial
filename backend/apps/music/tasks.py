import os
import re
import time
import tempfile
import zipfile
import rarfile
import shutil
import uuid
import logging
import traceback
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import timedelta
from django.core.files.storage import default_storage
from django.core.files.base import File
from django.utils import timezone
from django.utils.text import slugify
from django.core.files.base import ContentFile
from django.db import transaction, close_old_connections
from celery import shared_task
from celery.exceptions import SoftTimeLimitExceeded
from mutagen import File as MutagenFile
from django.utils.text import get_valid_filename
from .models import AlbumArchiveUpload, Track, Artist, AlbumZipExport, Genre, AlbumType, Album
from .utils import MockStorageConnector
from django.conf import settings
from apps.common.models import PublishStatus


logger = logging.getLogger(__name__)

TRACK_TITLE_MAX_LENGTH = Track._meta.get_field('title').max_length
TRACK_SLUG_MAX_LENGTH = Track._meta.get_field('slug').max_length or 500

FTP_UPLOAD_CONCURRENCY = 4

AUDIO_EXTENSIONS = (".mp3", ".flac", ".wav", ".m4a")

# پوشه‌ی موقت استخراج. برای آرشیوهای تا ۱۰ گیگ باید روی دیسکی باشد که فضای کافی دارد.
# در settings.py مقدار ARCHIVE_EXTRACT_DIR را روی یک volume بزرگ بگذارید (اختیاری).
ARCHIVE_EXTRACT_DIR = getattr(settings, "ARCHIVE_EXTRACT_DIR", None)
DISK_SAFETY_MARGIN = 1024 ** 3  # ۱ گیگ حاشیه‌ی امن


def _is_macos_junk(name):
    """فایل‌های ._xxx.mp3 و پوشه‌ی __MACOSX که مک داخل zip می‌گذارد؛ فایل صوتی واقعی نیستند."""
    parts = name.replace("\\", "/").split("/")
    return "__MACOSX" in parts or parts[-1].startswith("._")


def _extract_audio_members(archive, temp_dir):
    """
    فقط فایل‌های صوتی را استخراج می‌کند (نه کل آرشیو) و قبل از شروع، فضای دیسک را چک می‌کند.
    archive می‌تواند ZipFile یا RarFile باشد (هر دو infolist/extract دارند).
    """
    members = [
        m for m in archive.infolist()
        if not m.is_dir()
        and m.filename.lower().endswith(AUDIO_EXTENSIONS)
        and not _is_macos_junk(m.filename)
    ]
    needed = sum(m.file_size for m in members)
    free = shutil.disk_usage(temp_dir).free
    if needed + DISK_SAFETY_MARGIN > free:
        raise ValueError(
            f"فضای دیسک برای استخراج کافی نیست: نیاز به {needed / 1024 ** 3:.1f} گیگ، "
            f"فضای آزاد {free / 1024 ** 3:.1f} گیگ."
        )
    for m in members:
        archive.extract(m, temp_dir)


def _build_unique_track_slug(title: str) -> str:
    unique_suffix = uuid.uuid4().hex[:8]
    max_base_length = max(TRACK_SLUG_MAX_LENGTH - (len(unique_suffix) + 1), 1)
    base_slug = slugify(title or "", allow_unicode=True)[:max_base_length]
    return f"{base_slug}-{unique_suffix}" if base_slug else f"track-{unique_suffix}"


def _upload_track_audio(pending_item):
    track_instance = pending_item["track_instance"]
    with open(pending_item["file_path"], 'rb') as f:
        track_instance.audio_file.save(pending_item["filename"], File(f), save=False)
    return pending_item


@shared_task(
    bind=True,
    max_retries=3,
    default_retry_delay=10,
    soft_time_limit=14400,  # ۴ ساعت - استخراج+آپلود آرشیو تا ۱۰ گیگ
    time_limit=14700,
)
def process_album_archive_task(self, upload_record_id: int):
    temp_dir = None
    upload_record = None
    will_retry = False

    try:
        upload_record = AlbumArchiveUpload.objects.select_related("album").prefetch_related("album__main_artists").get(
            id=upload_record_id)
        album = upload_record.album

        upload_record.status = "extracting"
        upload_record.save(update_fields=["status"])

        temp_dir = tempfile.mkdtemp(dir=ARCHIVE_EXTRACT_DIR)

        # -------- archive_file روی local_scratch_storage است، نه FTP --------
        archive_path = upload_record.archive_file.path

        if not os.path.exists(archive_path) or os.path.getsize(archive_path) == 0:
            raise ValueError("فایل آرشیو یافت نشد یا خالی است.")

        archive_ext = os.path.splitext(archive_path)[1].lower()

        # -------- Extract --------
        if archive_ext == ".zip":
            with zipfile.ZipFile(archive_path, "r") as zip_ref:
                _extract_audio_members(zip_ref, temp_dir)
        elif archive_ext == ".rar":
            with rarfile.RarFile(archive_path, "r") as rar_ref:
                _extract_audio_members(rar_ref, temp_dir)
        else:
            raise ValueError("فرمت فایل آرشیو پشتیبانی نمی‌شود. فقط zip و rar مجاز است.")

        # استخراج ممکن است طولانی باشد؛ اتصال DB ممکن است در این مدت بسته شده باشد.
        close_old_connections()

        upload_record.status = "processing"
        upload_record.save(update_fields=["status"])

        # -------- Collect audio files --------
        audio_extensions = AUDIO_EXTENSIONS
        audio_files = [
            os.path.join(root, f)
            for root, _, files in os.walk(temp_dir)
            for f in files
            if f.lower().endswith(audio_extensions)
        ]

        if not audio_files:
            raise ValueError("هیچ فایل صوتی مجازی در آرشیو یافت نشد.")

        total_files = len(audio_files)
        cover_extracted = bool(album.cover_image)
        task_warnings = []

        used_track_numbers = set(album.tracks.values_list('track_number', flat=True))

        # =====================================================================
        pending_items = []

        for index, file_path in enumerate(audio_files):
            raw_filename = os.path.basename(file_path)
            filename = get_valid_filename(raw_filename).replace(" ", "-").replace("%", "-")
            try:
                os.chmod(file_path, 0o644)
            except Exception as e:
                logger.warning(f"Could not change permissions for {file_path}: {e}")

            try:
                try:
                    audio_raw = MutagenFile(file_path)
                    audio_meta = MutagenFile(file_path, easy=True)
                except Exception as meta_error:
                    logger.warning(f"Skipping {file_path}: Metadata read error - {meta_error}")
                    task_warnings.append(
                        f"خطا در خواندن متادیتا فایل {filename}: {type(meta_error).__name__}: {meta_error}"
                    )
                    continue

                if not audio_meta:
                    audio_meta = audio_raw
                    if not audio_meta:
                        task_warnings.append(f"فایل {filename} فاقد متادیتای معتبر است.")
                        continue

                # -------- Extract cover --------
                if not cover_extracted and audio_raw:
                    try:
                        image_data, mime_type = None, None

                        if hasattr(audio_raw, "tags") and audio_raw.tags:
                            for tag in audio_raw.tags.values():
                                if tag.__class__.__name__ == "APIC":
                                    image_data = tag.data
                                    mime_type = tag.mime
                                    break

                        if not image_data and hasattr(audio_raw, "pictures") and audio_raw.pictures:
                            pic = audio_raw.pictures[0]
                            image_data = pic.data
                            mime_type = pic.mime

                        if image_data:
                            ext = {"image/png": "png", "image/webp": "webp"}.get(mime_type, "jpg")
                            cover_filename = f"album_cover_{album.id}_{uuid.uuid4().hex[:6]}.{ext}"
                            album.cover_image.save(cover_filename, ContentFile(image_data), save=True)
                            cover_extracted = True
                    except Exception as cover_error:
                        logger.warning(f"Failed to extract cover from {file_path}: {cover_error}")
                        task_warnings.append(
                            f"خطا در استخراج کاور از {filename}: {type(cover_error).__name__}: {cover_error}"
                        )

                        # -------- Metadata Extraction --------
                        try:
                            raw_title_list = audio_meta.get("title", [filename]) if audio_meta else [filename]
                            raw_title = raw_title_list[0] if raw_title_list else filename
                            title_str = str(raw_title).strip() if raw_title is not None else ""
                            safe_title = title_str or os.path.splitext(filename)[0] or "Untitled"
                        except Exception:
                            safe_title = os.path.splitext(filename)[0] or "Untitled"

                        safe_slug = _build_unique_track_slug(safe_title)

                raw_track_number_list = audio_meta.get("tracknumber", [str(index + 1)])
                raw_track_number = raw_track_number_list[0] if raw_track_number_list else str(index + 1)
                try:
                    clean_track_str = str(raw_track_number).split("/")[0].strip()
                    track_number = int(clean_track_str) if clean_track_str.isdigit() else (index + 1)
                except (ValueError, TypeError, AttributeError):
                    track_number = index + 1

                while track_number in used_track_numbers:
                    track_number += 1
                used_track_numbers.add(track_number)

                album_artists = list(album.main_artists.all())

                if album_artists:
                    track_artists = album_artists
                else:
                    raw_artist_name_list = audio_meta.get("artist", [None])
                    raw_artist_name = raw_artist_name_list[0] if raw_artist_name_list else None
                    track_artist_name = str(raw_artist_name).strip() if raw_artist_name else None

                    track_artists = []
                    if track_artist_name:
                        found_artist = Artist.objects.filter(name__iexact=track_artist_name).first()
                        if found_artist:
                            track_artists.append(found_artist)

                    if not track_artists:
                        unknown_artist, _ = Artist.objects.get_or_create(
                            name="Unknown Artist", defaults={"artist_type": "other"}
                        )
                        track_artists.append(unknown_artist)

                genre_name_list = audio_meta.get("genre", [None])
                genre_name = genre_name_list[0] if genre_name_list else None
                genre_obj = None
                if genre_name:
                    genre_obj = Genre.objects.filter(name=str(genre_name)).only("id").first()

                duration_ms = 0
                if hasattr(audio_meta, "info") and hasattr(audio_meta.info, "length"):
                    try:
                        duration_ms = int(float(audio_meta.info.length) * 1000)
                    except (ValueError, TypeError):
                        pass

                track_instance = Track(
                    album=album,
                    track_number=track_number,
                    title=safe_title,
                    slug=safe_slug,
                    genre=genre_obj,
                    duration_ms=duration_ms,
                    status=PublishStatus.PUBLISHED,
                )

                pending_items.append({
                    "track_instance": track_instance,
                    "artist_objs": track_artists,
                    "file_path": file_path,
                    "filename": filename,
                })

            except Exception as track_error:
                logger.error(f"Track processing error on {file_path}: {traceback.format_exc()}")
                task_warnings.append(
                    f"خطا در پردازش فایل {filename}: {type(track_error).__name__}: {track_error}"
                )
                continue

        tracks_data_list = []
        completed_count = 0

        if pending_items:
            with ThreadPoolExecutor(max_workers=FTP_UPLOAD_CONCURRENCY) as executor:
                future_to_item = {
                    executor.submit(_upload_track_audio, item): item for item in pending_items
                }
                for future in as_completed(future_to_item):
                    item = future_to_item[future]
                    completed_count += 1
                    try:
                        future.result()
                        tracks_data_list.append({
                            "track_instance": item["track_instance"],
                            "artist_objs": item["artist_objs"],
                        })
                    except Exception as upload_err:
                        logger.error(f"Upload failed for {item['file_path']}: {traceback.format_exc()}")
                        task_warnings.append(
                            f"خطا در آپلود فایل {item['filename']}: {type(upload_err).__name__}: {upload_err}"
                        )

                    if completed_count % 5 == 0 or completed_count == total_files:
                        progress = int((completed_count / total_files) * 90)
                        AlbumArchiveUpload.objects.filter(id=upload_record_id).update(progress=progress)

        # آپلود به FTP طولانی بوده؛ قبل از کار با DB اتصال را بررسی/تازه می‌کنیم.
        close_old_connections()

        # -------- Database Save (Optimized Bulk Insert/Update) --------
        bulk_save_succeeded = False
        if tracks_data_list:
            try:
                with transaction.atomic():
                    tracks_to_create = [item["track_instance"] for item in tracks_data_list]

                    # ۱. ایجاد یا آپدیت یکجای تمام ترک‌ها با یک کوئری
                    Track.objects.bulk_create(
                        tracks_to_create,
                        update_conflicts=True,
                        unique_fields=['album', 'track_number'],
                        update_fields=['title', 'slug', 'genre', 'duration_ms', 'audio_file', 'status']
                    )

                    # ۲. بازیابی ID ترک‌های ایجادشده جهت اتصال Many-to-Many هنرمندان
                    track_map = {
                        t.track_number: t
                        for t in Track.objects.filter(
                            album=album,
                            track_number__in=[item["track_instance"].track_number for item in tracks_data_list]
                        )
                    }

                    # ۳. ساخت دسته‌جمعی روابط هنرمندان (Track.artists)
                    TrackArtistThrough = Track.artists.through
                    m2m_relations = []

                    for item in tracks_data_list:
                        num = item["track_instance"].track_number
                        saved_track = track_map.get(num)
                        if saved_track:
                            for artist in item["artist_objs"]:
                                m2m_relations.append(
                                    TrackArtistThrough(track_id=saved_track.id, artist_id=artist.id)
                                )

                    if m2m_relations:
                        TrackArtistThrough.objects.bulk_create(m2m_relations, ignore_conflicts=True)

                bulk_save_succeeded = True

            except Exception as db_err:
                logger.error(f"DB Bulk save failed for album {album.id}: {traceback.format_exc()}")
                task_warnings.append(
                    f"خطای دیتابیس در ذخیره دسته‌جمعی ترک‌ها: {type(db_err).__name__}: {db_err}"
                )

        # -------- Auto-Sync پلی‌لیست‌های ادیتوریال --------
        if album.album_type == AlbumType.EDITORIAL_PLAYLIST:
            from apps.playlists.models import sync_editorial_album_to_playlist
            try:
                sync_editorial_album_to_playlist(album)
            except Exception as sync_err:
                logger.error(f"Editorial playlist sync failed for album {album.id}: {traceback.format_exc()}")
                task_warnings.append(
                    f"خطا در همگام‌سازی پلی‌لیست ادیتوریال: {type(sync_err).__name__}: {sync_err}"
                )

        created_tracks_count = len(tracks_data_list) if bulk_save_succeeded else 0

        if created_tracks_count == 0:
            upload_record.status = "failed"
            upload_record.progress = 100
            if task_warnings:
                upload_record.error_log = "هیچ ترکی ساخته نشد. جزئیات خطاها:\n" + "\n".join(task_warnings)
            else:
                upload_record.error_log = "هیچ ترکی ساخته نشد و دلیل مشخصی هم ثبت نشد - لاگ Celery را بررسی کنید."
        else:
            upload_record.status = "completed"
            upload_record.progress = 100
            if task_warnings:
                upload_record.error_log = (
                    f"{created_tracks_count} ترک با موفقیت ساخته شد. هشدارهای جزئی:\n"
                    + "\n".join(task_warnings)
                )

        upload_record.save(update_fields=["status", "progress", "error_log"])

    except SoftTimeLimitExceeded:
        # SoftTimeLimitExceeded از Exception ارث می‌برد؛ بدون این بلاک وارد retry می‌شد و
        # کل استخراج/آپلود (و ترک‌های تکراری) از اول تکرار می‌شد.
        close_old_connections()
        logger.error(f"Soft time limit exceeded in task {upload_record_id}")
        if upload_record:
            upload_record.status = "failed"
            upload_record.error_log = "زمان پردازش آرشیو بیش از حد مجاز شد (Time limit)."
            upload_record.save(update_fields=["status", "error_log"])

    except ValueError as ve:
        if upload_record:
            upload_record.status = "failed"
            upload_record.error_log = str(ve)
            upload_record.save(update_fields=["status", "error_log"])
        logger.error(f"Validation Error in task {upload_record_id}: {ve}")

    except Exception as e:
        full_trace = traceback.format_exc()
        if upload_record:
            upload_record.status = "failed"
            upload_record.error_log = f"{type(e).__name__}: {e}\n\n{full_trace}"
            upload_record.save(update_fields=["status", "error_log"])
        logger.exception(f"Unexpected error in task {upload_record_id}")

        if self.request.retries < self.max_retries:
            will_retry = True
            raise self.retry(exc=e, countdown=10)

    finally:
        if temp_dir and os.path.exists(temp_dir):
            try:
                shutil.rmtree(temp_dir)
            except Exception as cleanup_err:
                logger.error(f"Failed to delete temp dir {temp_dir}: {cleanup_err}")

        if not will_retry and upload_record and upload_record.archive_file and upload_record.archive_file.name:
            try:
                upload_record.archive_file.storage.delete(upload_record.archive_file.name)
            except Exception as cleanup_err:
                logger.error(f"Failed to delete scratch archive file: {cleanup_err}")


@shared_task
def extract_track_metadata_task(track_id):
    try:
        track = Track.objects.get(id=track_id)
        old_title = track.title
        track.extract_metadata()

        update_fields_list = [
            'title', 'duration_ms', 'genre', 'track_number', 'release_date', 'cover_image'
        ]

        if track.title != old_title and not track.slug:
            track.slug = _build_unique_track_slug(track.title)
            update_fields_list.append('slug')

        track.save(update_fields=update_fields_list)
    except Track.DoesNotExist:
        pass
    except Exception as e:
        logger.error(f"Metadata extraction failed for track {track_id}: {traceback.format_exc()}")


@shared_task
def cleanup_old_album_zips():
    try:
        expiration_date = timezone.now() - timedelta(days=7)
        old_exports = AlbumZipExport.objects.filter(created_at__lt=expiration_date)

        deleted_count = 0
        for export in old_exports:
            if export.zip_file and export.zip_file.name:
                try:
                    default_storage.delete(export.zip_file.name)
                except Exception as e:
                    logger.error(f"Failed to remove remote zip {export.zip_file.name}: {traceback.format_exc()}")
                    continue
            export.delete()
            deleted_count += 1

        return f"Successfully deleted {deleted_count} old album zip caches."
    except Exception as e:
        logger.error(f"Error in cleanup_old_album_zips: {traceback.format_exc()}")
        return "Failed during cleanup."


ZIP_COPY_CHUNK_SIZE = 1024 * 1024  # 1MB
ZIP_INVALID_NAME_CHARS = re.compile(r'[\\/:*?"<>|\x00-\x1f]+')
ZIP_ENTRY_NAME_MAX_LENGTH = 120


def _build_zip_entry_name(track, position, used_names):
    ext = os.path.splitext(track.audio_file.name)[1].lower()
    number = track.track_number if track.track_number is not None else position

    title = ZIP_INVALID_NAME_CHARS.sub("-", track.title or "").strip(" .-")
    title = title[:ZIP_ENTRY_NAME_MAX_LENGTH] or f"track-{track.pk}"

    base = f"{number:02d} - {title}"
    name = f"{base}{ext}"
    counter = 2
    while name.lower() in used_names:
        name = f"{base} ({counter}){ext}"
        counter += 1
    used_names.add(name.lower())
    return name


def _discard_remote_file(name):
    if not name:
        return
    try:
        default_storage.delete(name)
    except Exception:
        logger.error("Could not delete remote zip %s: %s", name, traceback.format_exc())


def _prepare_zip_export(album, export_id):
    zip_export = None
    if export_id:
        zip_export = AlbumZipExport.objects.filter(pk=export_id, album=album).first()
    if zip_export is None:
        zip_export = AlbumZipExport.objects.create(album=album)
    return zip_export


@shared_task(bind=True, max_retries=3, default_retry_delay=10, soft_time_limit=1200, time_limit=1300)
def generate_album_zip_task(self, album_id: int, export_id: int = None):
    zip_export = None
    saved_name = None
    finalized = False

    def mark_failed():
        if zip_export is not None:
            AlbumZipExport.objects.filter(pk=zip_export.pk).update(
                status=AlbumZipExport.StatusChoices.FAILED
            )

    try:
        album = Album.objects.get(pk=album_id)
        zip_export = _prepare_zip_export(album, export_id)

        AlbumZipExport.objects.filter(pk=zip_export.pk).update(
            status=AlbumZipExport.StatusChoices.PROCESSING,
            task_id=self.request.id,
            created_at=timezone.now(),
            zip_file=None,
        )

        tracks = [
            t for t in album.tracks.filter(status=PublishStatus.PUBLISHED).order_by("track_number", "id")
            if t.audio_file
        ]
        if not tracks:
            raise ValueError("این آلبوم هیچ ترک منتشرشده‌ی دارای فایل صوتی ندارد.")

        with tempfile.TemporaryDirectory() as tmp_dir:
            local_zip_path = os.path.join(tmp_dir, "album.zip")

            used_names = set()
            with zipfile.ZipFile(local_zip_path, "w", compression=zipfile.ZIP_STORED, allowZip64=True) as zf:
                for position, track in enumerate(tracks, start=1):
                    arcname = _build_zip_entry_name(track, position, used_names)
                    info = zipfile.ZipInfo(arcname, date_time=time.localtime()[:6])
                    info.compress_type = zipfile.ZIP_STORED
                    info.external_attr = 0o644 << 16
                    try:
                        with default_storage.open(track.audio_file.name, "rb") as src, \
                                zf.open(info, "w") as dst:
                            shutil.copyfileobj(src, dst, ZIP_COPY_CHUNK_SIZE)
                    except Exception as track_err:
                        # زیپ ناقص هرگز نباید به کاربر برسد؛ کل عملیات fail می‌شود و retry می‌خورد.
                        raise RuntimeError(
                            f"خواندن فایل ترک {track.pk} برای ساخت زیپ ناموفق بود: "
                            f"{type(track_err).__name__}: {track_err}"
                        ) from track_err

            local_size = os.path.getsize(local_zip_path)
            remote_zip_name = f"exports/albums/album_{album.id}_{zip_export.id}_{int(time.time())}.zip"
            with open(local_zip_path, "rb") as f:
                saved_name = default_storage.save(remote_zip_name, File(f))

        try:
            remote_size = default_storage.size(saved_name)
        except Exception:
            remote_size = None
        if remote_size is not None and remote_size != local_size:
            raise RuntimeError(
                f"حجم فایل آپلودشده ({remote_size}) با حجم فایل محلی ({local_size}) برابر نیست."
            )

        updated = AlbumZipExport.objects.filter(pk=zip_export.pk).update(
            zip_file=saved_name,
            status=AlbumZipExport.StatusChoices.COMPLETED,
            created_at=timezone.now(),
        )
        if not updated:
            # وسط ساخت، ترک‌ها تغییر کرده و سیگنال رکورد را پاک کرده -> این زیپ قدیمی است.
            raise RuntimeError("رکورد خروجی زیپ در حین ساخت حذف شد (آلبوم تغییر کرده است).")
        finalized = True

        # زیپ‌های قدیمی همین آلبوم را پاک می‌کنیم تا روی storage انباشته نشوند.
        for old in AlbumZipExport.objects.filter(album=album).exclude(pk=zip_export.pk).exclude(
                status__in=[AlbumZipExport.StatusChoices.PENDING, AlbumZipExport.StatusChoices.PROCESSING]):
            if old.zip_file and old.zip_file.name:
                _discard_remote_file(old.zip_file.name)
            old.delete()

    except SoftTimeLimitExceeded:
        logger.error("generate_album_zip_task soft time limit exceeded for album %s", album_id)
        if not finalized:
            _discard_remote_file(saved_name)
            mark_failed()

    except Album.DoesNotExist:
        logger.error("generate_album_zip_task: album %s does not exist", album_id)

    except ValueError as ve:
        logger.error("generate_album_zip_task validation error for album %s: %s", album_id, ve)
        mark_failed()

    except Exception as exc:
        logger.exception("generate_album_zip_task failed for album %s", album_id)
        if not finalized:
            _discard_remote_file(saved_name)
        if self.request.retries < self.max_retries:
            raise self.retry(exc=exc, countdown=10)
        mark_failed()
        raise