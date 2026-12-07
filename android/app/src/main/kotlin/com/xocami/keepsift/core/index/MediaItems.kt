package com.xocami.keepsift.core.index

import android.content.ContentResolver
import android.content.ContentUris
import android.graphics.Bitmap
import android.net.Uri
import android.provider.MediaStore
import android.util.Size
import com.xocami.keepsift.core.MediaItem
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import java.io.ByteArrayOutputStream
import java.io.IOException

private const val THUMBNAIL_QUALITY = 85

/** Details and thumbnails of indexed photos for the screens that list them (§4). Blocking; call off the main thread. */
class MediaItems(private val db: KeepSiftDatabase, private val resolver: ContentResolver) {
    fun items(ids: List<Long>): List<MediaItem> = db.mediaIndex().byIds(ids).map(MediaEntry::toItem)

    /** Null when the photo is gone or the system cannot make a thumbnail. */
    fun thumbnail(id: Long, size: Int): ByteArray? = try {
        val bitmap = resolver.loadThumbnail(uriOf(id), Size(size, size), null)
        ByteArrayOutputStream().also { bitmap.compress(Bitmap.CompressFormat.JPEG, THUMBNAIL_QUALITY, it) }.toByteArray()
    } catch (e: IOException) {
        null
    }
}

internal val IMAGES: Uri = MediaStore.Images.Media.getContentUri(VOLUME)

internal fun uriOf(id: Long): Uri = ContentUris.withAppendedId(IMAGES, id)

internal fun MediaEntry.toItem() = MediaItem(
    id = mediaId,
    uri = uriOf(mediaId).toString(),
    sizeBytes = size,
    dateMillis = dateTaken ?: (dateModified * 1000),
    folder = bucket,
    width = width.toLong(),
    height = height.toLong(),
)
