package com.xocami.keepsift.core.duplicate

import android.content.ContentUris
import android.content.Context
import android.os.CancellationSignal
import android.os.ParcelFileDescriptor
import android.provider.MediaStore
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.db.blankHashes
import com.xocami.keepsift.core.index.VOLUME
import java.io.FileNotFoundException
import java.io.IOException
import java.nio.ByteBuffer
import java.nio.channels.FileChannel
import java.security.MessageDigest

private const val CHUNK = 64 * 1024

/** Exact groups as sorted media ids, and the candidates that could not be read (§5.3 stage 1). */
data class ExactGroups(val groups: List<List<Long>>, val skipped: Set<Long>)

/** Finds byte-identical photos in `media_index` and caches their SHA-1 in `hash_cache` (§5.3 stage 1). */
class ExactGroupFinder(private val db: KeepSiftDatabase, private val open: (mediaId: Long) -> FileChannel) {
    constructor(context: Context, db: KeepSiftDatabase) : this(db, { id ->
        val uri = ContentUris.withAppendedId(MediaStore.Images.Media.getContentUri(VOLUME), id)
        val fd = context.contentResolver.openFileDescriptor(uri, "r") ?: throw FileNotFoundException("no file for $uri")
        ParcelFileDescriptor.AutoCloseInputStream(fd).channel
    })

    /**
     * Blocking; call off the main thread and after `MediaIndexer.refresh`. Every quick hash is read
     * before any full hash, and each step reports `(0, total)` first, then each file read. Hashes are
     * written in batches as they are read, so those read before a cancel or a killed process are kept.
     */
    fun find(
        cancel: CancellationSignal? = null,
        onQuickHash: (done: Int, total: Int) -> Unit = { _, _ -> },
        onFullHash: (done: Int, total: Int) -> Unit = { _, _ -> },
    ): ExactGroups {
        val candidates = db.mediaIndex().all()
            .filter { it.kind == MediaKind.IMAGE }
            .groupsOf { Triple(it.size, it.width, it.height) }
        val cached = db.hashCache().valid(HASH_VERSION).associateBy { it.mediaId }
        val batch = mutableMapOf<Long, HashEntry>()
        val skipped = mutableSetOf<Long>()
        fun cachedOrBlank(entry: MediaEntry) = cached[entry.mediaId] ?: entry.blankHashes()

        /** Null if any read of the item fails; a quick hash already written in an earlier batch stays. */
        fun readHashes(entry: MediaEntry, read: (FileChannel) -> HashEntry): HashEntry? {
            cancel?.throwIfCanceled()
            return try {
                open(entry.mediaId).use { channel ->
                    if (channel.size() != entry.size) throw IOException("size changed since indexing")
                    read(channel).copy(computedAt = System.currentTimeMillis()).also { batch[entry.mediaId] = it }
                }
            } catch (e: IOException) {
                null
            } catch (e: SecurityException) {
                null
            }.also {
                if (it == null) {
                    skipped += entry.mediaId
                    batch -= entry.mediaId
                }
                if (batch.size == CACHE_BATCH) {
                    db.hashCache().upsert(batch.values.toList())
                    batch.clear()
                }
            }
        }

        val groups = try {
            val quickTotal = candidates.sumOf { group -> group.count { cached[it.mediaId]?.sha1Quick == null } }
            var quickDone = 0
            onQuickHash(0, quickTotal)
            val sameQuick = candidates.flatMap { group ->
                group.mapNotNull { entry ->
                    val known = cachedOrBlank(entry)
                    if (known.sha1Quick != null) return@mapNotNull entry to known
                    val read = readHashes(entry) { readQuick(it, entry.size, known) }
                    onQuickHash(++quickDone, quickTotal)
                    read?.let { entry to it }
                }.groupsOf { it.second.sha1Quick }
            }

            val fullTotal = sameQuick.sumOf { group -> group.count { it.second.sha1Full == null } }
            var fullDone = 0
            onFullHash(0, fullTotal)
            sameQuick.flatMap { group ->
                group.mapNotNull { (entry, known) ->
                    if (known.sha1Full != null) return@mapNotNull known
                    readHashes(entry) { readFull(it, entry.size, known) }.also { onFullHash(++fullDone, fullTotal) }
                }.groupsOf { it.sha1Full }.map { same -> same.map { it.mediaId }.sorted() }
            }.sortedBy { it.first() }
        } finally {
            db.hashCache().upsert(batch.values.toList())
        }
        return ExactGroups(groups, skipped)
    }
}

/** A file of at most two chunks is read whole, so its quick hash is also its full hash. */
private fun readQuick(channel: FileChannel, size: Long, known: HashEntry): HashEntry {
    if (size <= 2L * CHUNK) {
        val full = sha1 { it.update(readAt(channel, 0, size.toInt())) }
        return known.copy(sha1Quick = full, sha1Full = full)
    }
    return known.copy(
        sha1Quick = sha1 {
            it.update(readAt(channel, 0, CHUNK))
            it.update(readAt(channel, size - CHUNK, CHUNK))
            it.update(ByteBuffer.allocate(Long.SIZE_BYTES).putLong(size).array())
        },
    )
}

private fun readFull(channel: FileChannel, size: Long, known: HashEntry): HashEntry {
    var read = 0L
    val full = sha1 { digest ->
        val buffer = ByteBuffer.allocate(CHUNK)
        channel.position(0)
        while (true) {
            val n = channel.read(buffer)
            if (n < 0) break
            read += n
            buffer.flip()
            digest.update(buffer)
            buffer.clear()
        }
    }
    if (read != size) throw IOException("read $read of $size bytes")
    return known.copy(sha1Full = full)
}

private fun readAt(channel: FileChannel, position: Long, length: Int): ByteArray {
    val buffer = ByteBuffer.allocate(length)
    while (buffer.hasRemaining()) {
        if (channel.read(buffer, position + buffer.position()) < 0) throw IOException("file shorter than indexed")
    }
    return buffer.array()
}

private fun sha1(feed: (MessageDigest) -> Unit): String =
    MessageDigest.getInstance("SHA-1").also(feed).digest().joinToString("") { "%02x".format(it) }

private fun <T, K> List<T>.groupsOf(key: (T) -> K): List<List<T>> = groupBy(key).values.filter { it.size >= 2 }
