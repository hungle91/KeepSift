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
internal const val VOLUME = MediaStore.VOLUME_EXTERNAL_PRIMARY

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

/** Keeps `media_index` in step with the media MediaStore shows this app (§5.1). */
class MediaIndexer(private val context: Context, private val db: KeepSiftDatabase) {
    /**
     * Photos and videos. Blocking; call off the main thread. Writes nothing if access is missing, the
     * query fails or [cancel] fires, so a lost permission never empties the index. Progress reports
     * `(0, total)` once the rows are counted. Returns the number of skipped rows of each kind.
     */
    fun refresh(
        cancel: CancellationSignal? = null,
        onProgress: (done: Int, total: Int) -> Unit = { _, _ -> },
    ): Map<MediaKind, Int> {
        // Without access MediaStore returns only this app's own files instead of throwing.
        if (!hasVisualAccess()) throw SecurityException("no photo and video access")
        return index(
            listOf(
                MediaKind.IMAGE to MediaStore.Images.Media.getContentUri(VOLUME),
                MediaKind.VIDEO to MediaStore.Video.Media.getContentUri(VOLUME),
            ),
            cancel,
            onProgress,
        )
    }

    /** Like [refresh], for audio. Call only when the user opens the audio category (§5.1). */
    fun refreshAudio(cancel: CancellationSignal? = null, onProgress: (done: Int, total: Int) -> Unit = { _, _ -> }): Int {
        if (!context.hasAudioAccess()) throw SecurityException("no audio access")
        return index(listOf(MediaKind.AUDIO to MediaStore.Audio.Media.getContentUri(VOLUME)), cancel, onProgress)
            .getValue(MediaKind.AUDIO)
    }

    private fun index(
        collections: List<Pair<MediaKind, Uri>>,
        cancel: CancellationSignal?,
        onProgress: (done: Int, total: Int) -> Unit,
    ): Map<MediaKind, Int> {
        val cursors = mutableListOf<Cursor>()
        val rows = try {
            collections.forEach { (_, uri) -> cursors += query(uri, cancel) }
            val total = cursors.sumOf { it.count }
            var done = 0
            onProgress(0, total)
            val onRow = {
                cancel?.throwIfCanceled()
                onProgress(++done, total)
            }
            collections.zip(cursors).map { (collection, cursor) -> collection.first to readEntries(cursor, collection.first, onRow) }
        } finally {
            cursors.forEach(Cursor::close)
        }
        cancel?.throwIfCanceled()
        writeIndex(db, collections.mapTo(HashSet()) { it.first }, rows.flatMap { it.second.filterNotNull() })
        return rows.associate { (kind, kindRows) -> kind to kindRows.count { it == null } }
    }

    private fun granted(permission: String) =
        context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    private fun hasVisualAccess(): Boolean {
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
                    // Auto-clean rules move screenshots to trash, so audio must never match.
                    isScreenshot = kind != MediaKind.AUDIO && isScreenshot(relativePath, cursor.getString(displayName)),
                ),
            )
        }
    }
}
