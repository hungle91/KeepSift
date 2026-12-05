package com.xocami.keepsift.core.index

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.database.Cursor
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.provider.BaseColumns
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind

// Internal storage only, like the UUID_DEFAULT totals; cleaning an SD card frees no phone space (§5.1).
private const val VOLUME = MediaStore.VOLUME_EXTERNAL_PRIMARY

// Never `_data`: MediaStore is addressed by ID only (§9).
private val PROJECTION = arrayOf(
    BaseColumns._ID,
    MediaColumns.SIZE,
    MediaColumns.WIDTH,
    MediaColumns.HEIGHT,
    MediaColumns.DATE_TAKEN,
    MediaColumns.DATE_MODIFIED,
    MediaColumns.BUCKET_DISPLAY_NAME,
    MediaColumns.RELATIVE_PATH,
    MediaColumns.DISPLAY_NAME,
    MediaColumns.IS_FAVORITE,
)

/** Keeps `media_index` in step with the photos and videos MediaStore shows this app (§5.1). */
class MediaIndexer(private val context: Context, private val db: KeepSiftDatabase) {
    /**
     * Blocking; call off the main thread. Writes nothing if access is missing, the query fails or
     * [cancel] fires, so a lost permission never empties the index. Returns the number of skipped rows.
     */
    fun refresh(cancel: CancellationSignal? = null, onProgress: (done: Int, total: Int) -> Unit = { _, _ -> }): Int {
        // Without access MediaStore returns only this app's own files instead of throwing.
        if (!hasAccess()) throw SecurityException("no photo and video access")
        val rows = query(MediaStore.Images.Media.getContentUri(VOLUME), cancel).use { images ->
            query(MediaStore.Video.Media.getContentUri(VOLUME), cancel).use { videos ->
                val total = images.count + videos.count
                var done = 0
                val onRow = {
                    cancel?.throwIfCanceled()
                    onProgress(++done, total)
                }
                readEntries(images, MediaKind.IMAGE, onRow) + readEntries(videos, MediaKind.VIDEO, onRow)
            }
        }
        cancel?.throwIfCanceled()
        val entries = rows.filterNotNull()
        writeIndex(db, setOf(MediaKind.IMAGE, MediaKind.VIDEO), entries)
        return rows.size - entries.size
    }

    private fun hasAccess(): Boolean {
        fun granted(permission: String) = context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
        val full = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            granted(Manifest.permission.READ_MEDIA_IMAGES) && granted(Manifest.permission.READ_MEDIA_VIDEO)
        } else {
            granted(Manifest.permission.READ_EXTERNAL_STORAGE)
        }
        return full ||
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
            granted(Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED)
    }

    private fun query(collection: Uri, cancel: CancellationSignal?): Cursor =
        context.contentResolver.query(collection, PROJECTION, null, null, null, cancel)
            ?: throw IllegalStateException("MediaStore query returned null for $collection")
}

/** Replaces the [kinds] rows of `media_index` with [current], dropping hashes of removed ids. */
internal fun writeIndex(db: KeepSiftDatabase, kinds: Set<MediaKind>, current: List<MediaEntry>) = db.runInTransaction {
    val (upserts, removedIds) = diff(current, db.mediaIndex().all().filter { it.kind in kinds })
    db.mediaIndex().upsert(upserts)
    db.mediaIndex().delete(removedIds)
    db.hashCache().delete(removedIds)
}

/** One element per row; null for a row that cannot be indexed and counts as skipped (§5.1). */
internal fun readEntries(cursor: Cursor, kind: MediaKind, onRow: () -> Unit = {}): List<MediaEntry?> {
    val id = cursor.getColumnIndexOrThrow(BaseColumns._ID)
    val sizeCol = cursor.getColumnIndexOrThrow(MediaColumns.SIZE)
    val width = cursor.getColumnIndexOrThrow(MediaColumns.WIDTH)
    val height = cursor.getColumnIndexOrThrow(MediaColumns.HEIGHT)
    val dateTaken = cursor.getColumnIndexOrThrow(MediaColumns.DATE_TAKEN)
    val dateModifiedCol = cursor.getColumnIndexOrThrow(MediaColumns.DATE_MODIFIED)
    val bucket = cursor.getColumnIndexOrThrow(MediaColumns.BUCKET_DISPLAY_NAME)
    val relativePathCol = cursor.getColumnIndexOrThrow(MediaColumns.RELATIVE_PATH)
    val displayName = cursor.getColumnIndexOrThrow(MediaColumns.DISPLAY_NAME)
    val isFavorite = cursor.getColumnIndexOrThrow(MediaColumns.IS_FAVORITE)
    fun long(col: Int) = if (cursor.isNull(col)) null else cursor.getLong(col)

    return buildList {
        while (cursor.moveToNext()) {
            onRow()
            val size = long(sizeCol)
            val dateModified = long(dateModifiedCol)
            // Empty files would all hash alike and form a false exact group.
            if (size == null || size <= 0 || dateModified == null) {
                add(null)
                continue
            }
            val relativePath = cursor.getString(relativePathCol)
            add(
                MediaEntry(
                    mediaId = cursor.getLong(id),
                    kind = kind,
                    size = size,
                    width = cursor.getInt(width),
                    height = cursor.getInt(height),
                    dateTaken = long(dateTaken),
                    dateModified = dateModified,
                    bucket = cursor.getString(bucket),
                    relativePath = relativePath,
                    isFavorite = cursor.getInt(isFavorite) == 1,
                    isScreenshot = isScreenshot(relativePath, cursor.getString(displayName)),
                ),
            )
        }
    }
}
