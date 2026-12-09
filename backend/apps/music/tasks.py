import errno
import hashlib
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
from django.db import transaction, close_old_connections, connection, connections
from celery import shared_task
from celery.exceptions import SoftTimeLimitExceeded
from mutagen import File as MutagenFile
from .models import AlbumArchiveUpload, Track, Artist, AlbumZipExport, Genre, AlbumType, Album
from .utils import MockStorageConnector
from django.conf import settings
from apps.common.models import PublishStatus


logger = logging.getLogger(__name__)


def _field_max_length(model, field_name, default):
    try:
        return model._meta.get_field(field_name).max_length or default
    except Exception:
        return default


TRACK_SLUG_MAX_LENGTH = _field_max_length(Track, 'slug', 500)
# title در مدل TextField است (بدون سقف)؛ فقط برای ایمنی در برابر تگ‌های غیرعادی سقف می‌گذاریم.
TRACK_TITLE_MAX_LENGTH = _field_max_length(Track, 'title', 1000)
AUDIO_FIELD_MAX_LENGTH = _field_max_length(Track, 'audio_file', 100)

FTP_UPLOAD_CONCURRENCY = 4

AUDIO_EXTENSIONS = (".mp3", ".flac", ".wav", ".m4a")

# پوشه‌ی موقت استخراج. برای آرشیوهای تا ۱۰ گیگ باید روی دیسکی باشد که فضای کافی دارد.
# در settings.py مقدار ARCHIVE_EXTRACT_DIR را روی یک volume بزرگ بگذارید (اختیاری).
ARCHIVE_EXTRACT_DIR = getattr(settings, "ARCHIVE_EXTRACT_DIR", None)
DISK_SAFETY_MARGIN = 1024 ** 3  # ۱ گیگ حاشیه‌ی امن

EXTRACT_COPY_CHUNK = 1024 * 1024  # 1MB

# سقف طول «نام یک فایل» روی اکثر فایل‌سیستم‌ها/سرورهای FTP ۲۵۵ «بایت» است (نه حرف).
# حروف فارسی در UTF-8 دو بایت هستند؛ پس با حاشیه‌ی امن ۲۰۰ بایت کار می‌کنیم.
MAX_STORAGE_FILENAME_BYTES = 200
# اگر نام روی storage تکراری باشد، Django یک پسوند «_xxxxxxx» (۸ کاراکتر) اضافه می‌کند.
COLLISION_RESERVE = 9
UPLOAD_ATTEMPTS = 4            # تعداد تلاش برای آپلود هر ترک روی FTP
DB_ATTEMPTS = 3                # تعداد تلاش برای عملیات‌های حیاتی دیتابیس
ERROR_LOG_MAX_CHARS = 50000
MAX_TRACK_NUMBER = 32767       # سازگار با SmallInteger؛ مقادیر بزرگ‌تر از تگ‌های خراب می‌آیند

_CONTROL_CHARS = re.compile(r"[\x00-\x1f\x7f]")


# ---------------------------------------------------------------------------
# توابع کمکی عمومی
# ---------------------------------------------------------------------------

def _is_macos_junk(name):
    """فایل‌های ._xxx.mp3 و پوشه‌ی __MACOSX که مک داخل zip می‌گذارد؛ فایل صوتی واقعی نیستند."""
    parts = name.replace("\\", "/").split("/")
    return "__MACOSX" in parts or parts[-1].startswith("._")


def _natural_key(text):
    return [int(t) if t.isdigit() else t.lower() for t in re.split(r"(\d+)", text)]


def _clean_text(value, max_len=None):
    """متن تگ‌ها را تمیز می‌کند: حذف کاراکترهای کنترلی (\\x00 دیتابیس PostgreSQL را خراب می‌کند)
    و کوتاه‌کردن تا سقف فیلد."""
    if value is None:
        return ""
    try:
        text = str(value)
    except Exception:
        return ""
    text = " ".join(_CONTROL_CHARS.sub(" ", text).split())
    if max_len:
        text = text[:max_len].rstrip()
    return text


def _first_tag(meta, key):
    """اولین مقدار یک تگ را بدون هیچ استثنایی برمی‌گرداند (یا None)."""
    if meta is None:
        return None
    try:
        value = meta.get(key)
    except Exception:
        return None
    if isinstance(value, (list, tuple)):
        value = value[0] if value else None
    return value


def _truncate_utf8(text, max_bytes):
    return text.encode("utf-8", "ignore")[:max_bytes].decode("utf-8", "ignore")


def _truncate_error_log(text):
    if len(text) > ERROR_LOG_MAX_CHARS:
        return text[:ERROR_LOG_MAX_CHARS] + "\n... (ادامه‌ی لاگ به‌دلیل طولانی بودن حذف شد)"
    return text


def _refresh_db():
    """بعد از کارهای طولانی (استخراج/آپلود FTP) اتصال دیتابیس ممکن است توسط سرور بسته شده باشد.
    close_old_connections به‌تنهایی اتصال مرده را تشخیص نمی‌دهد؛ پس یک پینگ می‌زنیم."""
    try:
        close_old_connections()
    except Exception:
        pass
    try:
        with connection.cursor() as cursor:
            cursor.execute("SELECT 1")
    except Exception:
        try:
            connection.close()
        except Exception:
            pass


def _db_retry(func, attempts=DB_ATTEMPTS, label="db"):
    """اجرای یک عملیات دیتابیس با تازه‌سازی اتصال و تلاش مجدد."""
    last_exc = None
    for attempt in range(1, attempts + 1):
        try:
            _refresh_db()
            return func()
        except Exception as exc:  # noqa: BLE001
            last_exc = exc
            logger.warning("DB operation '%s' failed (attempt %s/%s): %s", label, attempt, attempts, exc)
            time.sleep(min(2 * attempt, 6))
    raise last_exc


def _update_record(record_id, **fields):
    """به‌روزرسانی رکورد آپلود با queryset.update (مستقل از instance کهنه) + تلاش مجدد."""
    if "error_log" in fields and fields["error_log"] is not None:
        fields["error_log"] = _truncate_error_log(fields["error_log"])
    try:
        _db_retry(lambda: AlbumArchiveUpload.objects.filter(id=record_id).update(**fields), label="update_record")
    except Exception:
        logger.error("Could not update upload record %s: %s", record_id, traceback.format_exc())


# ---------------------------------------------------------------------------
# نام فایل امن (رفع مشکل نام‌های طولانی)
# ---------------------------------------------------------------------------

def _storage_path_overhead(track_instance):
    """طول پیشوندِ مسیر (upload_to) که قبل از نام فایل در audio_file.name قرار می‌گیرد."""
    try:
        probe = Track._meta.get_field("audio_file").generate_filename(track_instance, "x.mp3")
        return max(len(probe) - len("x.mp3"), 0)
    except Exception:
        return 40


def _build_storage_filename(original_name, track_instance=None):
    """
    نام امن برای ذخیره روی storage می‌سازد؛ هرچقدر نام اصلی طولانی باشد.

    - کاراکترهای غیرمجاز حذف می‌شوند (رفتار قبلی: فاصله و % به «-» تبدیل می‌شود).
    - اگر نام از سقف طول (حرف: max_length فیلد، بایت: ۲۰۰) بلندتر بود، «از انتهای نام» کم می‌شود
      و یک هش کوتاه (۸ حرف) چسبانده می‌شود تا دو نام کوتاه‌شده‌ی شبیه هم با هم برخورد نکنند.
    - پسوند فایل همیشه حفظ می‌شود.
    """
    base = os.path.basename(str(original_name).replace("\\", "/"))
    stem, ext = os.path.splitext(base)
    ext = ext.lower()
    if ext not in AUDIO_EXTENSIONS:
        ext = ".mp3"

    digest = hashlib.sha1(base.encode("utf-8", "ignore")).hexdigest()[:8]

    stem = stem.replace(" ", "-").replace("%", "-")
    stem = re.sub(r"[^\w\-.]", "", stem)
    stem = stem.strip(".-_")
    if not stem:
        stem = f"track-{digest}"

    overhead = _storage_path_overhead(track_instance) if track_instance is not None else 40
    char_budget = AUDIO_FIELD_MAX_LENGTH - overhead - len(ext) - COLLISION_RESERVE
    byte_budget = MAX_STORAGE_FILENAME_BYTES - len(ext) - COLLISION_RESERVE

    if len(stem) > char_budget or len(stem.encode("utf-8")) > byte_budget:
        tail = f"-{digest}"
        head_chars = max(char_budget - len(tail), 0)
        head_bytes = max(byte_budget - len(tail), 0)
        head = _truncate_utf8(stem[:head_chars], head_bytes).rstrip(".-_")
        if head:
            stem = head + tail
        else:
            stem = digest[:max(min(char_budget, byte_budget), 1)]

    return f"{stem}{ext}"


def _build_unique_track_slug(title: str) -> str:
    unique_suffix = uuid.uuid4().hex[:8]
    max_base_length = max(TRACK_SLUG_MAX_LENGTH - (len(unique_suffix) + 1), 1)
    base_slug = slugify(title or "", allow_unicode=True)[:max_base_length]
    return f"{base_slug}-{unique_suffix}" if base_slug else f"track-{unique_suffix}"


# ---------------------------------------------------------------------------
# استخراج آرشیو
# ---------------------------------------------------------------------------

def _member_display_name(member, is_zip):
    """نام اصلی عضو آرشیو (فقط برای نمایش/عنوان؛ هرگز برای نوشتن روی دیسک استفاده نمی‌شود)."""
    name = member.filename
    if is_zip and not (member.flag_bits & 0x800):
        # zip بدون پرچم UTF-8: پایتون نام را cp437 می‌خواند. اگر در اصل UTF-8 بوده، برمی‌گردانیم.
        try:
            name = member.filename.encode("cp437").decode("utf-8")
        except (UnicodeEncodeError, UnicodeDecodeError):
            pass
    return os.path.basename(name.replace("\\", "/"))


def _member_is_encrypted(member, is_zip):
    try:
        return bool(member.flag_bits & 0x1) if is_zip else bool(member.needs_password())
    except Exception:
        return False


def _extract_audio_members(archive, temp_dir, task_warnings, is_zip=True):
    """
    فقط فایل‌های صوتی را استخراج می‌کند و آن‌ها را با «نام کوتاه و امن» (00001.mp3 ...) روی دیسک
    می‌نویسد؛ بنابراین نام طولانی/ناسازگار/خطرناک (مثل ../) هرگز مشکل ایجاد نمی‌کند.
    نام اصلی فقط در حافظه نگه داشته می‌شود. خروجی: لیست دیکشنری‌های {path, name}
    مرتب‌شده بر اساس نام (ترتیب طبیعی).
    """
    members = [
        m for m in archive.infolist()
        if not m.is_dir()
        and m.filename.lower().endswith(AUDIO_EXTENSIONS)
        and not _is_macos_junk(m.filename)
    ]
    if not members:
        raise ValueError("هیچ فایل صوتی مجازی (mp3/flac/wav/m4a) در آرشیو یافت نشد.")

    if any(_member_is_encrypted(m, is_zip) for m in members):
        raise ValueError("آرشیو رمزدار است. لطفاً آرشیو بدون رمز بسازید و دوباره آپلود کنید.")

    needed = sum(m.file_size for m in members)
    free = shutil.disk_usage(temp_dir).free
    if needed + DISK_SAFETY_MARGIN > free:
        raise ValueError(
            f"فضای دیسک برای استخراج کافی نیست: نیاز به {needed / 1024 ** 3:.1f} گیگ، "
            f"فضای آزاد {free / 1024 ** 3:.1f} گیگ."
        )

    members.sort(key=lambda m: _natural_key(_member_display_name(m, is_zip)))

    extracted = []
    for seq, member in enumerate(members, start=1):
        display_name = _member_display_name(member, is_zip)
        ext = os.path.splitext(member.filename)[1].lower()
        dest = os.path.join(temp_dir, f"{seq:05d}{ext}")
        try:
            with archive.open(member) as src, open(dest, "wb") as dst:
                shutil.copyfileobj(src, dst, EXTRACT_COPY_CHUNK)
            if os.path.getsize(dest) == 0:
                raise ValueError("فایل خالی است")
            try:
                os.chmod(dest, 0o644)
            except Exception as chmod_err:
                logger.warning("Could not chmod %s: %s", dest, chmod_err)
            extracted.append({"path": dest, "name": display_name})
        except OSError as exc:
            _silent_remove(dest)
            if exc.errno == errno.ENOSPC:
                raise ValueError("فضای دیسک حین استخراج تمام شد.")
            logger.warning("Extraction OS error for %s: %s", display_name, exc)
            task_warnings.append(f"استخراج فایل {display_name} ناموفق بود: {type(exc).__name__}: {exc}")
        except Exception as exc:  # BadZipFile (CRC)، BadRarFile، RuntimeError و ...
            _silent_remove(dest)
            logger.warning("Corrupt/incomplete member %s: %s", display_name, exc)
            task_warnings.append(f"فایل {display_name} در آرشیو خراب/ناقص است و رد شد: {type(exc).__name__}: {exc}")

    return extracted


def _silent_remove(path):
    try:
        if os.path.exists(path):
            os.remove(path)
    except Exception:
        pass


# ---------------------------------------------------------------------------
# آپلود و ذخیره‌ی دیتابیس
# ---------------------------------------------------------------------------

def _upload_track_audio(pending_item):
    """آپلود یک ترک روی storage (FTP) با چند بار تلاش مجدد؛ هر تلاش فایل را از اول باز می‌کند."""
    track_instance = pending_item["track_instance"]
    last_exc = None
    try:
        for attempt in range(1, UPLOAD_ATTEMPTS + 1):
            filename = pending_item["filename"]
            if attempt >= 2:
                # لایه‌ی اطمینان: اگر تلاش اول به هر دلیلی (مثلاً محدودیت نام در FTP) شکست خورد،
                # با یک نام کوتاه و تضمینی امن دوباره امتحان می‌کنیم.
                ext = os.path.splitext(filename)[1]
                filename = f"{uuid.uuid4().hex[:12]}{ext}"
            try:
                with open(pending_item["file_path"], 'rb') as f:
                    track_instance.audio_file.save(filename, File(f), save=False)
                return pending_item
            except Exception as exc:  # noqa: BLE001
                last_exc = exc
                logger.warning("Upload attempt %s/%s failed for %s: %s",
                               attempt, UPLOAD_ATTEMPTS, pending_item["filename"], exc)
                if attempt < UPLOAD_ATTEMPTS:
                    time.sleep(min(3 * attempt, 15))
        raise last_exc
    finally:
        # هر thread اتصال DB مخصوص خودش را دارد؛ اگر باز شده بود ببندیم.
        try:
            connections.close_all()
        except Exception:
            pass


def _link_artists(track, artists):
    through = Track.artists.through
    through.objects.bulk_create(
        [through(track_id=track.id, artist_id=a.id) for a in artists], ignore_conflicts=True
    )


def _save_tracks_to_db(album, items, task_warnings):
    """
    ذخیره‌ی ترک‌ها. ابتدا به‌صورت یک‌جا (سریع)؛ اگر شکست خورد، ترک‌به‌ترک (تا یک ترک بد
    باعث از دست رفتن بقیه نشود). خروجی: لیست آیتم‌هایی که واقعاً ذخیره شدند.
    """
    def bulk():
        with transaction.atomic():
            tracks = [it["track_instance"] for it in items]
            Track.objects.bulk_create(
                tracks,
                update_conflicts=True,
                unique_fields=['album', 'track_number'],
                update_fields=['title', 'slug', 'genre', 'duration_ms', 'audio_file', 'status']
            )
            track_map = {
                t.track_number: t
                for t in Track.objects.filter(
                    album=album, track_number__in=[t.track_number for t in tracks]
                )
            }
            through = Track.artists.through
            relations = []
            for it in items:
                saved = track_map.get(it["track_instance"].track_number)
                if saved:
                    for artist in it["artist_objs"]:
                        relations.append(through(track_id=saved.id, artist_id=artist.id))
            if relations:
                through.objects.bulk_create(relations, ignore_conflicts=True)

    try:
        _db_retry(bulk, label="bulk_save_tracks")
        return list(items)
    except Exception as bulk_err:
        logger.error("Bulk save failed for album %s, falling back to per-track: %s",
                     album.id, traceback.format_exc())
        task_warnings.append(
            f"ذخیره‌ی دسته‌جمعی ناموفق بود ({type(bulk_err).__name__}: {bulk_err})؛ ذخیره‌ی تک‌تک ترک‌ها انجام شد."
        )

    saved_items = []
    for it in items:
        t = it["track_instance"]

        def single():
            with transaction.atomic():
                obj, _ = Track.objects.update_or_create(
                    album=album,
                    track_number=t.track_number,
                    defaults={
                        "title": t.title, "slug": t.slug, "genre": t.genre,
                        "duration_ms": t.duration_ms, "audio_file": t.audio_file.name,
                        "status": t.status,
                    },
                )
                _link_artists(obj, it["artist_objs"])

        try:
            _db_retry(single, label=f"save_track_{t.track_number}")
            saved_items.append(it)
        except Exception as exc:  # noqa: BLE001
            logger.error("Single track save failed (%s): %s", t.title, traceback.format_exc())
            task_warnings.append(f"ذخیره‌ی ترک «{t.title}» در دیتابیس ناموفق بود: {type(exc).__name__}: {exc}")
            if t.audio_file and t.audio_file.name:
                _discard_remote_file(t.audio_file.name)
    return saved_items


def _extract_cover(audio_raw):
    """(image_bytes, mime) یا (None, None)."""
    tags = getattr(audio_raw, "tags", None)
    if tags:
        try:
            for tag in tags.values():
                if tag.__class__.__name__ == "APIC":
                    return tag.data, tag.mime
        except Exception:
            pass
        try:  # m4a
            covr = tags.get("covr") if hasattr(tags, "get") else None
            if covr:
                cover = covr[0]
                mime = "image/png" if getattr(cover, "imageformat", None) == 14 else "image/jpeg"
                return bytes(cover), mime
        except Exception:
            pass
    pictures = getattr(audio_raw, "pictures", None)
    if pictures:
        return pictures[0].data, pictures[0].mime
    return None, None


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
    uploaded_names = []  # برای پاک‌سازی فایل‌های یتیم روی FTP در صورت شکست کامل

    try:
        upload_record = AlbumArchiveUpload.objects.select_related("album").prefetch_related(
            "album__main_artists").get(id=upload_record_id)
        album = upload_record.album

        _update_record(upload_record_id, status="extracting", progress=0)

        temp_dir = tempfile.mkdtemp(dir=ARCHIVE_EXTRACT_DIR)

        # -------- archive_file روی local_scratch_storage است، نه FTP --------
        archive_path = upload_record.archive_file.path

        if not os.path.exists(archive_path) or os.path.getsize(archive_path) == 0:
            raise ValueError("فایل آرشیو یافت نشد یا خالی است.")

        archive_ext = os.path.splitext(archive_path)[1].lower()
        task_warnings = []

        # -------- Extract --------
        try:
            if archive_ext == ".zip":
                with zipfile.ZipFile(archive_path, "r") as zip_ref:
                    extracted_files = _extract_audio_members(zip_ref, temp_dir, task_warnings, is_zip=True)
            elif archive_ext == ".rar":
                with rarfile.RarFile(archive_path, "r") as rar_ref:
                    extracted_files = _extract_audio_members(rar_ref, temp_dir, task_warnings, is_zip=False)
            else:
                raise ValueError("فرمت فایل آرشیو پشتیبانی نمی‌شود. فقط zip و rar مجاز است.")
        except (zipfile.BadZipFile, rarfile.BadRarFile, rarfile.NotRarFile) as arc_err:
            raise ValueError(f"فایل آرشیو خراب یا ناقص است و باز نشد: {arc_err}")
        except (rarfile.RarCannotExec, rarfile.PasswordRequired, rarfile.NeedFirstVolume) as rar_err:
            raise ValueError(f"خواندن فایل RAR ممکن نیست ({type(rar_err).__name__}: {rar_err}). "
                             f"در صورت امکان از zip استفاده کنید.")

        # استخراج طولانی بوده؛ اتصال DB را بررسی/تازه می‌کنیم.
        _refresh_db()
        _update_record(upload_record_id, status="processing")

        if not extracted_files:
            raise ValueError("هیچ فایل صوتیِ سالمی در آرشیو یافت نشد.\n" + "\n".join(task_warnings))

        cover_extracted = bool(album.cover_image)
        used_track_numbers = set(album.tracks.values_list('track_number', flat=True))
        album_artists = list(album.main_artists.all())

        # =====================================================================
        pending_items = []

        for index, entry in enumerate(extracted_files):
            file_path = entry["path"]
            original_name = entry["name"]
            try:
                # --- متادیتا: خرابی تگ‌ها نباید ترک سالم را حذف کند؛ فقط خرابی خودِ فایل صوتی ---
                try:
                    audio_raw = MutagenFile(file_path)
                except Exception as meta_error:
                    logger.warning("Skipping %s: unreadable audio - %s", original_name, meta_error)
                    task_warnings.append(
                        f"فایل {original_name} قابل خواندن نیست (احتمالاً خراب است): "
                        f"{type(meta_error).__name__}: {meta_error}"
                    )
                    continue
                if audio_raw is None:
                    task_warnings.append(f"فایل {original_name} فرمت صوتیِ معتبر ندارد و رد شد.")
                    continue

                try:
                    audio_meta = MutagenFile(file_path, easy=True)
                except Exception:
                    audio_meta = None
                if audio_meta is None:
                    audio_meta = audio_raw  # tags ممکن است None باشد؛ _first_tag این را تحمل می‌کند

                # -------- Extract cover --------
                if not cover_extracted:
                    try:
                        image_data, mime_type = _extract_cover(audio_raw)
                        if image_data:
                            ext = {"image/png": "png", "image/webp": "webp"}.get(mime_type, "jpg")
                            cover_filename = f"album_cover_{album.id}_{uuid.uuid4().hex[:6]}.{ext}"
                            album.cover_image.save(cover_filename, ContentFile(image_data), save=False)
                            album.save(update_fields=["cover_image"])
                            cover_extracted = True
                    except Exception as cover_error:
                        logger.warning("Failed to extract cover from %s: %s", original_name, cover_error)
                        task_warnings.append(
                            f"خطا در استخراج کاور از {original_name}: {type(cover_error).__name__}: {cover_error}"
                        )

                # -------- عنوان --------
                fallback_title = _clean_text(os.path.splitext(original_name)[0], TRACK_TITLE_MAX_LENGTH)
                safe_title = (
                    _clean_text(_first_tag(audio_meta, "title"), TRACK_TITLE_MAX_LENGTH)
                    or fallback_title
                    or "Untitled"
                )
                safe_slug = _build_unique_track_slug(safe_title)

                # -------- شماره‌ی ترک --------
                track_number = index + 1
                raw_track_number = _first_tag(audio_meta, "tracknumber")
                if raw_track_number is not None:
                    clean_track_str = str(raw_track_number).split("/")[0].strip()
                    if clean_track_str.isdigit():
                        try:
                            parsed = int(clean_track_str)
                            if 1 <= parsed <= MAX_TRACK_NUMBER:
                                track_number = parsed
                        except (ValueError, TypeError):
                            pass
                while track_number in used_track_numbers:
                    track_number += 1
                used_track_numbers.add(track_number)

                # -------- هنرمندان --------
                if album_artists:
                    track_artists = album_artists
                else:
                    track_artist_name = _clean_text(_first_tag(audio_meta, "artist"), 255)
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

                # -------- ژانر --------
                genre_name = _clean_text(_first_tag(audio_meta, "genre"))
                genre_obj = None
                if genre_name:
                    genre_obj = Genre.objects.filter(name=genre_name).only("id").first()

                # -------- مدت زمان --------
                duration_ms = 0
                info = getattr(audio_raw, "info", None)
                if info is not None and hasattr(info, "length"):
                    try:
                        duration_ms = max(int(float(info.length) * 1000), 0)
                    except (ValueError, TypeError, OverflowError):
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
                    # هرچقدر نام اصلی طولانی باشد، نام ذخیره‌سازی امن و کوتاه‌شده است
                    "filename": _build_storage_filename(original_name, track_instance),
                    "display_name": original_name,
                })

            except Exception as track_error:
                logger.error("Track processing error on %s: %s", original_name, traceback.format_exc())
                task_warnings.append(
                    f"خطا در پردازش فایل {original_name}: {type(track_error).__name__}: {track_error}"
                )
                continue

        tracks_data_list = []
        completed_count = 0
        total_pending = len(pending_items)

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
                        if item["track_instance"].audio_file and item["track_instance"].audio_file.name:
                            uploaded_names.append(item["track_instance"].audio_file.name)
                    except Exception as upload_err:
                        logger.error("Upload failed for %s: %s", item["display_name"], traceback.format_exc())
                        task_warnings.append(
                            f"خطا در آپلود فایل {item['display_name']}: {type(upload_err).__name__}: {upload_err}"
                        )

                    if completed_count % 5 == 0 or completed_count == total_pending:
                        progress = int((completed_count / total_pending) * 90)
                        _update_record(upload_record_id, progress=progress)

        # آپلود به FTP طولانی بوده؛ قبل از کار با DB اتصال را بررسی/تازه می‌کنیم.
        _refresh_db()

        # -------- Database Save --------
        saved_items = []
        if tracks_data_list:
            saved_items = _save_tracks_to_db(album, tracks_data_list, task_warnings)
            # فایل‌هایی که روی FTP رفتند ولی رکوردشان ساخته نشد، یتیم‌اند؛ پاکشان می‌کنیم.
            saved_files = {it["track_instance"].audio_file.name for it in saved_items}
            for orphan in set(uploaded_names) - saved_files:
                _discard_remote_file(orphan)

        # -------- Auto-Sync پلی‌لیست‌های ادیتوریال --------
        if saved_items and album.album_type == AlbumType.EDITORIAL_PLAYLIST:
            from apps.playlists.models import sync_editorial_album_to_playlist
            try:
                _refresh_db()
                sync_editorial_album_to_playlist(album)
            except Exception as sync_err:
                logger.error("Editorial playlist sync failed for album %s: %s", album.id, traceback.format_exc())
                task_warnings.append(
                    f"خطا در همگام‌سازی پلی‌لیست ادیتوریال: {type(sync_err).__name__}: {sync_err}"
                )

        created_tracks_count = len(saved_items)

        if created_tracks_count == 0:
            if task_warnings:
                error_log = "هیچ ترکی ساخته نشد. جزئیات خطاها:\n" + "\n".join(task_warnings)
            else:
                error_log = "هیچ ترکی ساخته نشد و دلیل مشخصی هم ثبت نشد - لاگ Celery را بررسی کنید."
            _update_record(upload_record_id, status="failed", progress=100, error_log=error_log)
        else:
            error_log = ""
            if task_warnings:
                error_log = (
                    f"{created_tracks_count} ترک با موفقیت ساخته شد. هشدارهای جزئی:\n"
                    + "\n".join(task_warnings)
                )
            _update_record(upload_record_id, status="completed", progress=100, error_log=error_log)

    except SoftTimeLimitExceeded:
        # SoftTimeLimitExceeded از Exception ارث می‌برد؛ بدون این بلاک وارد retry می‌شد و
        # کل استخراج/آپلود (و ترک‌های تکراری) از اول تکرار می‌شد.
        logger.error("Soft time limit exceeded in task %s", upload_record_id)
        _update_record(upload_record_id, status="failed",
                       error_log="زمان پردازش آرشیو بیش از حد مجاز شد (Time limit).")

    except AlbumArchiveUpload.DoesNotExist:
        logger.error("AlbumArchiveUpload %s does not exist", upload_record_id)

    except ValueError as ve:
        _update_record(upload_record_id, status="failed", error_log=str(ve))
        logger.error("Validation Error in task %s: %s", upload_record_id, ve)

    except Exception as e:
        full_trace = traceback.format_exc()
        _update_record(upload_record_id, status="failed", error_log=f"{type(e).__name__}: {e}\n\n{full_trace}")
        logger.exception("Unexpected error in task %s", upload_record_id)

        if self.request.retries < self.max_retries:
            will_retry = True
            raise self.retry(exc=e, countdown=10)

    finally:
        if temp_dir and os.path.exists(temp_dir):
            try:
                shutil.rmtree(temp_dir)
            except Exception as cleanup_err:
                logger.error("Failed to delete temp dir %s: %s", temp_dir, cleanup_err)

        if not will_retry and upload_record and upload_record.archive_file and upload_record.archive_file.name:
            try:
                upload_record.archive_file.storage.delete(upload_record.archive_file.name)
            except Exception as cleanup_err:
                logger.error("Failed to delete scratch archive file: %s", cleanup_err)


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