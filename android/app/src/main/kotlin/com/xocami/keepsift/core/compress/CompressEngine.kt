package com.xocami.keepsift.core.compress

import android.Manifest
import android.content.ContentResolver
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.ImageDecoder
import android.media.ExifInterface
import android.net.Uri
import android.os.Bundle
import android.os.CancellationSignal
import android.os.Environment
import android.os.OperationCanceledException
import android.os.StatFs
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import android.system.ErrnoException
import android.system.OsConstants
import android.util.Log
import com.xocami.keepsift.core.CompressEstimate
import com.xocami.keepsift.core.CompressFinished
import com.xocami.keepsift.core.CompressLevel
import com.xocami.keepsift.core.CompressPage
import com.xocami.keepsift.core.CompressStop
import com.xocami.keepsift.core.CompressedPair
import com.xocami.keepsift.core.MediaItem
import com.xocami.keepsift.core.MediaPermission
import com.xocami.keepsift.core.index.IMAGES
import com.xocami.keepsift.core.index.keysetSelection
import com.xocami.keepsift.core.index.uriOf
import com.xocami.keepsift.core.index.visualAccess
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.IOException

/** Where the compressed copies go, as MediaStore writes `RELATIVE_PATH`. */
val COPY_FOLDER = "${Environment.DIRECTORY_PICTURES}/KeepSift/"

private const val JPEG = "image/jpeg"
private const val MIN_CANDIDATE_BYTES = 300L * 1024
private const val SPACE_MARGIN_BYTES = 50L * 1024 * 1024
private const val ESTIMATE_CACHE_SIZE = 1000
private const val COPY_CHUNK = 256 * 1024
private const val IN_CHUNK = 500
private const val TAG = "CompressEngine"

/**
 * Compresses photos into new copies in [COPY_FOLDER], never touching the originals (§5.5). Blocking; call off the
 * main thread. [freeBytes] is the free space of the shared storage, replaced by tests; [alreadyCompressed] are the ids S12 leaves out (§6).
 */
class CompressEngine(
    private val context: Context,
    private val freeBytes: () -> Long = { StatFs((context.getExternalFilesDir(null) ?: context.filesDir).path).availableBytes },
    private val alreadyCompressed: () -> Set<Long> = { emptySet() },
) {
    private val resolver: ContentResolver = context.contentResolver

    private data class Original(val id: Long, val size: Long, val dateModified: Long, val dateTaken: Long?, val name: String?, val mime: String?)

    /** A photo read for its copy: the JPEG bytes and the EXIF tags to put in them. */
    private class Encoded(val bytes: ByteArray, val exif: Map<String, String>)

    /** What became of one photo of a run; [NoSpace] stops the run. */
    private sealed interface Outcome {
        data object Unreadable : Outcome
        data object NoGain : Outcome
        data object NoSpace : Outcome
        class Written(val pair: CompressedPair) : Outcome
    }

    private data class SampleKey(val id: Long, val level: CompressLevel, val size: Long, val dateModified: Long)

    private val sampled = object : LinkedHashMap<SampleKey, Long>(16, 0.75f, true) {
        override fun removeEldestEntry(eldest: MutableMap.MutableEntry<SampleKey, Long>) = size > ESTIMATE_CACHE_SIZE
    }

    /** S12's list (§5.5); a page shorter than [limit] can still be followed by more when it had motion photos. */
    fun candidates(afterSize: Long?, afterId: Long?, limit: Int): CompressPage {
        val keyset = keysetSelection(afterSize, afterId)
        val base = "${MediaColumns.MIME_TYPE} = ? AND ${MediaColumns.SIZE} >= ? AND " +
            "(${MediaColumns.RELATIVE_PATH} IS NULL OR ${MediaColumns.RELATIVE_PATH} NOT LIKE ?)"
        val args = Bundle().apply {
            putString(ContentResolver.QUERY_ARG_SQL_SELECTION, keyset?.let { "$base AND (${it.first})" } ?: base)
            putStringArray(
                ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS,
                arrayOf(JPEG, "$MIN_CANDIDATE_BYTES", "$COPY_FOLDER%") + (keyset?.second ?: emptyArray()),
            )
            putString(ContentResolver.QUERY_ARG_SQL_SORT_ORDER, "${MediaColumns.SIZE} DESC, ${MediaColumns._ID} ASC")
            putInt(ContentResolver.QUERY_ARG_LIMIT, limit)
        }
        val columns = arrayOf(
            MediaColumns._ID,
            MediaColumns.SIZE,
            MediaColumns.DATE_TAKEN,
            MediaColumns.DATE_MODIFIED,
            MediaColumns.BUCKET_DISPLAY_NAME,
            MediaColumns.WIDTH,
            MediaColumns.HEIGHT,
        )
        val rows = query(IMAGES, columns, args).use {
            buildList {
                while (it.moveToNext()) {
                    val id = it.getLong(0)
                    add(
                        MediaItem(
                            id = id,
                            uri = uriOf(id).toString(),
                            sizeBytes = it.getLong(1),
                            dateMillis = if (it.isNull(2)) it.getLong(3) * 1000 else it.getLong(2),
                            folder = it.getString(4),
                            width = it.getLong(5),
                            height = it.getLong(6),
                        ),
                    )
                }
            }
        }
        val last = rows.lastOrNull()?.takeIf { rows.size == limit }
        val marked = alreadyCompressed()
        return CompressPage(rows.filterNot { it.id in marked || isMotionPhoto(xmp(it.id)) }, last?.sizeBytes, last?.id)
    }

    /** Throws [IOException] when [ids] has photos but no sample could be compressed. */
    fun estimate(ids: List<Long>, level: CompressLevel): CompressEstimate {
        val originals = originals(ids)
        val before = originals.values.sumOf { it.size }
        val results = samples(originals.mapValues { it.value.size }).mapNotNull { id ->
            val original = originals.getValue(id)
            val key = SampleKey(id, level, original.size, original.dateModified)
            val copy = synchronized(sampled) { sampled[key] } ?: try {
                encode(id, level).size.toLong().also { synchronized(sampled) { sampled[key] = it } }
            } catch (e: IOException) {
                null
            } catch (e: SecurityException) {
                null
            }
            copy?.let { Sample(original.size, it) }
        }
        if (results.isEmpty() && originals.isNotEmpty()) throw IOException("No sample photo could be compressed")
        return CompressEstimate(before, estimateAfter(before, results))
    }

    /**
     * Compresses [ids] one by one (§5.5). A cancel, missing space or lost access stops the run; the copies already
     * written stay, and the one being written goes.
     */
    fun run(ids: List<Long>, level: CompressLevel, cancel: CancellationSignal, onProgress: (done: Int, total: Int) -> Unit): CompressFinished {
        if (context.visualAccess() == MediaPermission.DENIED) return CompressFinished(emptyList(), 0, 0, CompressStop.NO_ACCESS)
        removeLeftovers()
        val pairs = mutableListOf<CompressedPair>()
        var noGain = 0L
        var unreadable = 0L
        onProgress(0, ids.size)
        for ((index, id) in ids.withIndex()) {
            // Whatever stops the run, the pairs already written go back with it.
            val stop = if (cancel.isCanceled) {
                CompressStop.CANCELLED
            } else {
                try {
                    when (val outcome = compressOne(id, level, cancel)) {
                        Outcome.Unreadable -> null.also { unreadable++ }
                        Outcome.NoGain -> null.also { noGain++ }
                        Outcome.NoSpace -> CompressStop.NO_SPACE
                        is Outcome.Written -> null.also { pairs += outcome.pair }
                    }
                } catch (e: OperationCanceledException) {
                    CompressStop.CANCELLED
                } catch (e: SecurityException) {
                    CompressStop.NO_ACCESS
                } catch (e: IOException) {
                    if (e.isNoSpace()) CompressStop.NO_SPACE else CompressStop.FAILED.also { Log.e(TAG, "writing a copy failed", e) }
                } catch (e: RuntimeException) {
                    Log.e(TAG, "compression failed", e)
                    CompressStop.FAILED
                }
            }
            if (stop != null) return CompressFinished(pairs, noGain, unreadable, stop)
            onProgress(index + 1, ids.size)
        }
        return CompressFinished(pairs, noGain, unreadable, CompressStop.COMPLETED)
    }

    /** Reads the original again, as it may have changed since S12 listed it (§5.5). */
    private fun compressOne(id: Long, level: CompressLevel, cancel: CancellationSignal): Outcome {
        val original = originals(listOf(id))[id]?.takeIf { it.mime == JPEG } ?: return Outcome.Unreadable
        if (freeBytes() < original.size + SPACE_MARGIN_BYTES) return Outcome.NoSpace
        val encoded = try {
            Encoded(encode(id, level), exifOf(id))
        } catch (e: IOException) {
            if (e.isNoSpace()) throw e
            return Outcome.Unreadable
        }
        if (!hasGain(original.size, encoded.bytes.size.toLong())) return Outcome.NoGain
        return Outcome.Written(write(original, encoded, cancel))
    }

    private fun locationGranted() =
        context.checkSelfPermission(Manifest.permission.ACCESS_MEDIA_LOCATION) == PackageManager.PERMISSION_GRANTED

    // Without the permission MediaStore hides the location; asking for the original then throws.
    private fun readUri(id: Long): Uri = uriOf(id).let { if (locationGranted()) MediaStore.setRequireOriginal(it) else it }

    private fun encode(id: Long, level: CompressLevel): ByteArray = try {
        val bitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(resolver, readUri(id))) { decoder, info, _ ->
            val target = targetSize(info.size.width, info.size.height, level)
            if (target.width != info.size.width || target.height != info.size.height) decoder.setTargetSize(target.width, target.height)
            decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
        }
        try {
            val out = ByteArrayOutputStream()
            if (!bitmap.compress(Bitmap.CompressFormat.JPEG, quality(level), out)) throw IOException("JPEG encoder refused photo $id")
            out.toByteArray()
        } finally {
            bitmap.recycle()
        }
    } catch (e: OutOfMemoryError) {
        throw IOException("Photo $id is too large to compress", e)
    }

    private fun write(original: Original, encoded: Encoded, cancel: CancellationSignal): CompressedPair {
        val temp = File.createTempFile("compress", ".jpg", context.cacheDir)
        try {
            temp.writeBytes(encoded.bytes)
            ExifInterface(temp).apply {
                encoded.exif.forEach(::setAttribute)
                setAttribute(ExifInterface.TAG_ORIENTATION, ExifInterface.ORIENTATION_NORMAL.toString())
                saveAttributes()
            }
            val values = ContentValues().apply {
                put(MediaColumns.DISPLAY_NAME, copyName(original))
                put(MediaColumns.MIME_TYPE, JPEG)
                put(MediaColumns.RELATIVE_PATH, COPY_FOLDER)
                put(MediaColumns.IS_PENDING, 1)
                original.dateTaken?.let { put(MediaColumns.DATE_TAKEN, it) }
            }
            val uri = resolver.insert(IMAGES, values) ?: throw IOException("MediaStore refused the copy of ${original.id}")
            try {
                checkNotNull(resolver.openOutputStream(uri)) { "No output stream for $uri" }.use { out ->
                    temp.inputStream().use { input ->
                        val buffer = ByteArray(COPY_CHUNK)
                        while (true) {
                            cancel.throwIfCanceled()
                            val read = input.read(buffer)
                            if (read < 0) break
                            out.write(buffer, 0, read)
                        }
                    }
                }
                resolver.update(uri, ContentValues().apply { put(MediaColumns.IS_PENDING, 0) }, null, null)
            } catch (e: Throwable) {
                resolver.delete(uri, null, null)
                throw e
            }
            val copyId = ContentUris.parseId(uri)
            val copy = originals(listOf(copyId))[copyId]
            return CompressedPair(
                originalId = original.id,
                originalSize = original.size,
                originalDateModified = original.dateModified,
                copyId = copyId,
                copySize = copy?.size ?: encoded.bytes.size.toLong(),
                copyDateModified = copy?.dateModified ?: 0,
            )
        } finally {
            temp.delete()
        }
    }

    /** The originals of [pairs] that may go to the trash (§5.5); the default query leaves out pending and trashed rows. */
    fun originalsStillPaired(pairs: List<CompressedPair>): List<Long> {
        val seen = originals(pairs.flatMap { listOf(it.originalId, it.copyId) }).mapValues { (_, it) -> Seen(it.size, it.dateModified) }
        return originalsStillPaired(pairs, seen)
    }

    private fun exifOf(id: Long): Map<String, String> {
        val source = (resolver.openInputStream(readUri(id)) ?: throw IOException("No input stream for $id")).use { ExifInterface(it) }
        // Without the permission the location reads as zeros, which would place the copy at 0°, 0°.
        val gps = locationGranted()
        return COPIED_EXIF_TAGS.filter { gps || !it.startsWith("GPS") }.mapNotNull { tag -> source.getAttribute(tag)?.let { tag to it } }.toMap()
    }

    private fun copyName(original: Original): String =
        "${original.name?.substringBeforeLast('.')?.takeIf { it.isNotBlank() } ?: "IMG_${original.id}"}_ks.jpg"

    // A photo that cannot be read stays listed; the run counts it as unreadable.
    private fun xmp(id: Long): String? = try {
        resolver.openInputStream(uriOf(id))?.use { ExifInterface(it).getAttributeBytes(ExifInterface.TAG_XMP)?.decodeToString() }
    } catch (e: IOException) {
        null
    } catch (e: SecurityException) {
        null
    }

    /** Copies left pending by a run that died before it could remove them (§5.5). */
    private fun removeLeftovers() {
        val args = Bundle().apply {
            putString(ContentResolver.QUERY_ARG_SQL_SELECTION, "${MediaColumns.RELATIVE_PATH} = ? AND ${MediaColumns.OWNER_PACKAGE_NAME} = ?")
            putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, arrayOf(COPY_FOLDER, context.packageName))
            putInt(MediaStore.QUERY_ARG_MATCH_PENDING, MediaStore.MATCH_ONLY)
        }
        val ids = query(IMAGES, arrayOf(MediaColumns._ID), args).use { buildList { while (it.moveToNext()) add(it.getLong(0)) } }
        for (id in ids) {
            try {
                resolver.delete(uriOf(id), null, null)
            } catch (e: SecurityException) {
                // Not ours after all; the system expires it.
            }
        }
    }

    private fun originals(ids: List<Long>): Map<Long, Original> = buildMap {
        val columns = arrayOf(
            MediaColumns._ID,
            MediaColumns.SIZE,
            MediaColumns.DATE_MODIFIED,
            MediaColumns.DATE_TAKEN,
            MediaColumns.DISPLAY_NAME,
            MediaColumns.MIME_TYPE,
        )
        for (chunk in ids.distinct().chunked(IN_CHUNK)) {
            val args = Bundle().apply {
                putString(ContentResolver.QUERY_ARG_SQL_SELECTION, "${MediaColumns._ID} IN (${chunk.joinToString(",") { "?" }})")
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, chunk.map(Long::toString).toTypedArray())
            }
            query(IMAGES, columns, args).use {
                while (it.moveToNext()) {
                    val id = it.getLong(0)
                    put(
                        id,
                        Original(
                            id = id,
                            size = it.getLong(1),
                            dateModified = it.getLong(2),
                            dateTaken = if (it.isNull(3)) null else it.getLong(3),
                            name = it.getString(4),
                            mime = it.getString(5),
                        ),
                    )
                }
            }
        }
    }

    // Null would read as no photos, so it fails instead.
    private fun query(uri: Uri, columns: Array<String>, args: Bundle) =
        checkNotNull(resolver.query(uri, columns, args, null)) { "MediaStore query returned null" }
}

private fun Throwable.isNoSpace(): Boolean = generateSequence(this) { it.cause }.any {
    (it is ErrnoException && it.errno == OsConstants.ENOSPC) || it.message?.contains("ENOSPC") == true
}
