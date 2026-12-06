package com.xocami.keepsift.core.duplicate

import android.content.ContentUris
import android.content.Context
import android.os.CancellationSignal
import android.os.OperationCanceledException
import android.provider.MediaStore
import android.util.Size
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.blankHashes
import com.xocami.keepsift.core.index.VOLUME
import java.io.IOException
import java.util.concurrent.Callable
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.ExecutionException
import java.util.concurrent.ExecutorCompletionService
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.math.max

/** Rows written to `hash_cache` at a time, so a killed scan resumes after the last batch (§10). */
internal const val CACHE_BATCH = 200
private const val CANCEL_POLL_MS = 50L

/** ARGB pixels of a photo's thumbnail, row by row. */
class Thumbnail(val argb: IntArray, val width: Int, val height: Int)

/** Caches dHash, sharpness and brightness from each photo's thumbnail in `hash_cache` (§5.3 stage 2). */
class ThumbnailHasher(
    private val db: KeepSiftDatabase,
    private val load: (mediaId: Long, cancel: CancellationSignal) -> Thumbnail,
) {
    constructor(context: Context, db: KeepSiftDatabase) : this(db, { id, cancel ->
        val uri = ContentUris.withAppendedId(MediaStore.Images.Media.getContentUri(VOLUME), id)
        val bitmap = context.contentResolver.loadThumbnail(uri, Size(256, 256), cancel)
        try {
            val argb = IntArray(bitmap.width * bitmap.height)
            bitmap.getPixels(argb, 0, bitmap.width, 0, 0, bitmap.width, bitmap.height)
            Thumbnail(argb, bitmap.width, bitmap.height)
        } finally {
            bitmap.recycle()
        }
    })

    /**
     * Blocking; call off the main thread. [ids] are the photos stage 2 compares, chosen by the caller
     * (§5.3); ids not in `media_index` are ignored. Returns the skipped ids. Progress reports
     * `(0, total)` first. Rows are written whole, in batches, and those finished before a cancel are kept.
     */
    fun hash(ids: List<Long>, cancel: CancellationSignal? = null, onProgress: (done: Int, total: Int) -> Unit = { _, _ -> }): Set<Long> {
        val index = db.mediaIndex().all().associateBy { it.mediaId }
        val cached = db.hashCache().valid(HASH_VERSION).associateBy { it.mediaId }
        val todo = ids.distinct().mapNotNull { index[it] }.filter { cached[it.mediaId]?.hasStage2() != true }

        // A CancellationSignal holds one provider remote, so each load gets its own and a stop fires them all.
        val stopped = AtomicBoolean()
        val running = ConcurrentHashMap.newKeySet<CancellationSignal>()
        fun stopAll() {
            stopped.set(true)
            running.forEach(CancellationSignal::cancel)
        }

        val pool = Executors.newFixedThreadPool(max(1, Runtime.getRuntime().availableProcessors() - 1))
        val results = ExecutorCompletionService<Pair<Long, HashEntry?>>(pool)
        val batch = mutableListOf<HashEntry>()
        val skipped = mutableSetOf<Long>()
        var failure: Throwable? = null
        try {
            todo.forEach { entry ->
                results.submit(
                    Callable {
                        val signal = CancellationSignal()
                        running += signal
                        try {
                            if (stopped.get()) signal.cancel()
                            entry.mediaId to read(entry, cached[entry.mediaId] ?: entry.blankHashes(), signal)
                        } finally {
                            running -= signal
                        }
                    },
                )
            }
            var taken = 0
            var done = 0
            onProgress(0, todo.size)
            while (taken < todo.size) {
                // Polled: a listener would replace the one the caller may have set on [cancel].
                if (cancel?.isCanceled == true) stopAll()
                val result = results.poll(CANCEL_POLL_MS, TimeUnit.MILLISECONDS) ?: continue
                taken++
                val (id, row) = try {
                    result.get()
                } catch (e: ExecutionException) {
                    if (e.cause !is OperationCanceledException) failure = failure ?: e.cause
                    stopAll()
                    continue
                }
                if (row == null) skipped += id else batch += row
                if (batch.size == CACHE_BATCH) {
                    val full = batch.toList()
                    batch.clear()
                    db.hashCache().upsert(full)
                }
                onProgress(++done, todo.size)
            }
        } finally {
            stopAll()
            pool.shutdown()
            db.hashCache().upsert(batch)
        }
        failure?.let { throw it }
        cancel?.throwIfCanceled()
        return skipped
    }

    /** Null if the thumbnail cannot be read. */
    private fun read(entry: MediaEntry, known: HashEntry, signal: CancellationSignal): HashEntry? {
        signal.throwIfCanceled()
        val thumbnail = try {
            load(entry.mediaId, signal)
        } catch (e: IOException) {
            return null
        } catch (e: SecurityException) {
            return null
        }
        if (thumbnail.width <= 0 || thumbnail.height <= 0) return null
        return known.copy(
            dhash = dHash(thumbnail.argb, thumbnail.width, thumbnail.height),
            sharpness = sharpness(thumbnail.argb, thumbnail.width, thumbnail.height),
            brightness = brightness(thumbnail.argb, thumbnail.width, thumbnail.height),
            computedAt = System.currentTimeMillis(),
        )
    }
}

private fun HashEntry.hasStage2() = dhash != null && sharpness != null && brightness != null
