package com.xocami.keepsift.core.index

import android.content.ContentResolver
import android.content.ContentUris
import android.graphics.Bitmap
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Bundle
import android.provider.MediaStore
import android.provider.MediaStore.Files.FileColumns
import android.provider.MediaStore.MediaColumns
import android.util.Size
import com.xocami.keepsift.core.CategoryItem
import com.xocami.keepsift.core.CategoryKind
import com.xocami.keepsift.core.CategoryPage
import com.xocami.keepsift.core.MediaItem
import com.xocami.keepsift.core.TrashItem
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import java.io.ByteArrayOutputStream
import java.io.IOException
import kotlin.math.roundToInt

private const val THUMBNAIL_QUALITY = 85

/** Details and thumbnails of indexed photos for the screens that list them (§4). Blocking; call off the main thread. */
class MediaItems(private val db: KeepSiftDatabase, private val resolver: ContentResolver) {
    fun items(ids: List<Long>): List<MediaItem> = db.mediaIndex().byIds(ids).map(MediaEntry::toItem)

    /** Up to [limit] photos the `compressed` table marks, newest id first, after [afterId] (§5.5, §6). */
    fun compressedItems(afterId: Long?, limit: Int): List<MediaItem> {
        val ids = db.compressed().valid().map { it.mediaId }.filter { afterId == null || it < afterId }.sortedDescending().take(limit)
        return items(ids).sortedByDescending { it.id }
    }

    /** Null when the photo or video is gone or the system cannot make a thumbnail. */
    fun thumbnail(id: Long, size: Int, video: Boolean): ByteArray? {
        val uri = uriOf(id, video)
        val system = try {
            resolver.loadThumbnail(uri, Size(size, size), null)
        } catch (e: IOException) {
            null
        }
        // Some devices hand back their cached thumbnail whatever the size asked (192×144 on a
        // Xiaomi with Android 16), too small to judge sharpness on S05 and S06.
        val tooSmall = system == null || maxOf(system.width, system.height) < size / 2
        val bitmap = (if (!video && tooSmall) decode(uri, size) else null) ?: system ?: return null
        return ByteArrayOutputStream().also { bitmap.compress(Bitmap.CompressFormat.JPEG, THUMBNAIL_QUALITY, it) }.toByteArray()
    }

    /** The photo itself, scaled down to fit [size]; null when it cannot be read. */
    private fun decode(uri: Uri, size: Int): Bitmap? = try {
        ImageDecoder.decodeBitmap(ImageDecoder.createSource(resolver, uri)) { decoder, info, _ ->
            val scale = minOf(1f, size.toFloat() / maxOf(info.size.width, info.size.height))
            decoder.setTargetSize(
                maxOf(1, (info.size.width * scale).roundToInt()),
                maxOf(1, (info.size.height * scale).roundToInt()),
            )
            decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
        }
    } catch (e: IOException) {
        null
    }

    /** [limit] items of the category after the keyset, read from MediaStore, so what the app may see is all there is (S07). */
    fun categoryPage(kind: CategoryKind, afterSize: Long?, afterId: Long?, limit: Int): CategoryPage {
        val uri = collectionOf(kind)
        val keyset = keysetSelection(afterSize, afterId)
        val args = Bundle().apply {
            keyset?.let {
                putString(ContentResolver.QUERY_ARG_SQL_SELECTION, it.first)
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, it.second)
            }
            putString(ContentResolver.QUERY_ARG_SQL_SORT_ORDER, "${MediaColumns.SIZE} DESC, ${MediaColumns._ID} ASC")
            putInt(ContentResolver.QUERY_ARG_LIMIT, limit)
        }
        val columns = arrayOf(
            MediaColumns._ID,
            MediaColumns.SIZE,
            MediaColumns.DATE_TAKEN,
            MediaColumns.DATE_MODIFIED,
            MediaColumns.DISPLAY_NAME,
            MediaColumns.BUCKET_DISPLAY_NAME,
            MediaColumns.WIDTH,
            MediaColumns.HEIGHT,
        )
        val items = query(uri, columns, args).use {
            buildList {
                while (it.moveToNext()) {
                    val id = it.getLong(0)
                    add(
                        CategoryItem(
                            media = MediaItem(
                                id = id,
                                uri = uriOf(id, kind).toString(),
                                sizeBytes = if (it.isNull(1)) 0 else it.getLong(1),
                                // Audio shows when the file last changed (#58).
                                dateMillis = if (kind != CategoryKind.AUDIO && !it.isNull(2)) {
                                    it.getLong(2)
                                } else {
                                    it.getLong(3) * 1000
                                },
                                folder = it.getString(5),
                                width = it.getLong(6),
                                height = it.getLong(7),
                            ),
                            name = it.getString(4),
                        ),
                    )
                }
            }
        }
        if (keyset != null) return CategoryPage(items, null, null)
        var count = 0L
        var bytes = 0L
        query(uri, arrayOf(MediaColumns.SIZE), Bundle()).use {
            while (it.moveToNext()) {
                count++
                if (!it.isNull(0)) bytes += it.getLong(0)
            }
        }
        return CategoryPage(items, count, bytes)
    }

    // Null would read as an empty category, so it fails instead.
    private fun query(uri: Uri, columns: Array<String>, args: Bundle) =
        checkNotNull(resolver.query(uri, columns, args, null)) { "MediaStore query returned null" }

    /** The photos, videos and audio in the system trash that MediaStore shows this app (§5.4). */
    fun trash(): List<TrashItem> {
        val args = Bundle().apply {
            putString(ContentResolver.QUERY_ARG_SQL_SELECTION, CLEANABLE_TYPES)
            putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_ONLY)
        }
        val columns = arrayOf(
            FileColumns._ID,
            FileColumns.MEDIA_TYPE,
            FileColumns.SIZE,
            FileColumns.DATE_EXPIRES,
            FileColumns.DISPLAY_NAME,
        )
        // Null would read as an empty trash, so it fails instead.
        return checkNotNull(resolver.query(FILES, columns, args, null)) {
            "MediaStore query returned null"
        }.use {
            buildList {
                while (it.moveToNext()) {
                    add(
                        TrashItem(
                            id = it.getLong(0),
                            kind = kindOfMediaType(it.getInt(1)),
                            sizeBytes = if (it.isNull(2)) 0 else it.getLong(2),
                            expiresAtMillis = if (it.isNull(3)) null else it.getLong(3) * 1000,
                            name = trashName(it.getString(4)),
                        ),
                    )
                }
            }
        }
    }
}

internal val IMAGES: Uri = MediaStore.Images.Media.getContentUri(VOLUME)

internal val VIDEOS: Uri = MediaStore.Video.Media.getContentUri(VOLUME)

internal val AUDIO: Uri = MediaStore.Audio.Media.getContentUri(VOLUME)

internal val FILES: Uri = MediaStore.Files.getContentUri(VOLUME)

/** The `MediaStore.Files` selection of what S07 lists and the cleanups take: photos, videos and audio. */
internal val CLEANABLE_TYPES =
    "${FileColumns.MEDIA_TYPE} IN (${FileColumns.MEDIA_TYPE_IMAGE}, ${FileColumns.MEDIA_TYPE_VIDEO}, ${FileColumns.MEDIA_TYPE_AUDIO})"

/** For a row of [CLEANABLE_TYPES]; any other type is a bug in the query. */
internal fun kindOfMediaType(type: Int): CategoryKind = when (type) {
    FileColumns.MEDIA_TYPE_IMAGE -> CategoryKind.IMAGE
    FileColumns.MEDIA_TYPE_VIDEO -> CategoryKind.VIDEO
    FileColumns.MEDIA_TYPE_AUDIO -> CategoryKind.AUDIO
    else -> throw IllegalArgumentException("Not a cleanable media type: $type")
}

internal fun collectionOf(kind: CategoryKind): Uri = when (kind) {
    CategoryKind.IMAGE -> IMAGES
    CategoryKind.VIDEO -> VIDEOS
    CategoryKind.AUDIO -> AUDIO
}

internal fun uriOf(id: Long, kind: CategoryKind = CategoryKind.IMAGE): Uri = ContentUris.withAppendedId(collectionOf(kind), id)

internal fun uriOf(id: Long, video: Boolean): Uri = uriOf(id, if (video) CategoryKind.VIDEO else CategoryKind.IMAGE)

internal fun MediaEntry.toItem() = MediaItem(
    id = mediaId,
    uri = uriOf(mediaId).toString(),
    sizeBytes = size,
    dateMillis = dateTaken ?: (dateModified * 1000),
    folder = bucket,
    width = width.toLong(),
    height = height.toLong(),
)
