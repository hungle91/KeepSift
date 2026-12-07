package com.xocami.keepsift.core.index

import android.content.ContentResolver
import android.content.ContentUris
import android.graphics.Bitmap
import android.net.Uri
import android.os.Bundle
import android.provider.MediaStore
import android.provider.MediaStore.Files.FileColumns
import android.util.Size
import com.xocami.keepsift.core.MediaItem
import com.xocami.keepsift.core.TrashItem
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import java.io.ByteArrayOutputStream
import java.io.IOException

private const val THUMBNAIL_QUALITY = 85

/** Details and thumbnails of indexed photos for the screens that list them (§4). Blocking; call off the main thread. */
class MediaItems(private val db: KeepSiftDatabase, private val resolver: ContentResolver) {
    fun items(ids: List<Long>): List<MediaItem> = db.mediaIndex().byIds(ids).map(MediaEntry::toItem)

    /** Null when the photo or video is gone or the system cannot make a thumbnail. */
    fun thumbnail(id: Long, size: Int, video: Boolean): ByteArray? = try {
        val bitmap = resolver.loadThumbnail(uriOf(id, video), Size(size, size), null)
        ByteArrayOutputStream().also { bitmap.compress(Bitmap.CompressFormat.JPEG, THUMBNAIL_QUALITY, it) }.toByteArray()
    } catch (e: IOException) {
        null
    }

    /** The photos and videos in the system trash that MediaStore shows this app (§5.4). */
    fun trash(): List<TrashItem> {
        val args = Bundle().apply {
            putString(
                ContentResolver.QUERY_ARG_SQL_SELECTION,
                "${FileColumns.MEDIA_TYPE} IN (${FileColumns.MEDIA_TYPE_IMAGE}, ${FileColumns.MEDIA_TYPE_VIDEO})",
            )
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
                            isVideo = it.getInt(1) == FileColumns.MEDIA_TYPE_VIDEO,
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

internal val FILES: Uri = MediaStore.Files.getContentUri(VOLUME)

internal fun uriOf(id: Long, video: Boolean = false): Uri = ContentUris.withAppendedId(if (video) VIDEOS else IMAGES, id)

internal fun MediaEntry.toItem() = MediaItem(
    id = mediaId,
    uri = uriOf(mediaId).toString(),
    sizeBytes = size,
    dateMillis = dateTaken ?: (dateModified * 1000),
    folder = bucket,
    width = width.toLong(),
    height = height.toLong(),
)
