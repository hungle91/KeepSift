package com.xocami.keepsift.core.duplicate

import android.os.CancellationSignal
import com.xocami.keepsift.core.db.KeepSiftDatabase

/** Finds similar groups among photos `ThumbnailHasher` has hashed (§5.3 stage 2, full-library scan). */
class SimilarGroupFinder(private val db: KeepSiftDatabase) {
    /**
     * Blocking; call off the main thread. [ids] are the photos given to `ThumbnailHasher`. Returns
     * groups of at least two ids, each sorted, ordered by first id. Throws `OperationCanceledException`
     * on [cancel]. [onProgress] counts the photos of the first pass, which is nearly all the work:
     * `(0, total)` first, `(total, total)` when it ends.
     */
    fun find(
        ids: List<Long>,
        cancel: CancellationSignal? = null,
        onProgress: (done: Int, total: Int) -> Unit = { _, _ -> },
    ): List<List<Long>> = similarGroupsAmong(comparablePhotos(db, ids), onProgress) { cancel?.throwIfCanceled() }
}

/**
 * The groups [similarGroups] gives for every pair of [photos] (§5.3 stage 2 step 3, full-library scan).
 * No pair is kept: a few thousand photos that look alike make millions of them. Each Hamming distance
 * from 0 to T gets a pass by id, which is the order [similarGroups] sorts into, over the photos that
 * have a pair at that distance; most of a library has none. [checkCancelled] runs once per photo per
 * pass and stops the work by throwing.
 */
internal fun similarGroupsAmong(
    photos: List<SimilarPhoto>,
    onProgress: (done: Int, total: Int) -> Unit = { _, _ -> },
    checkCancelled: () -> Unit = {},
): List<List<Long>> {
    val byId = photos.sortedBy { it.id }
    val distances = pairDistances(byId, onProgress, checkCancelled)
    val merger = GroupMerger()
    for (distance in 0..MAX_HAMMING) {
        val level = byId.filterIndexed { i, _ -> distances[i] and (1 shl distance) != 0 }
        val hashes = LongArray(level.size) { level[it].dhash }
        for (i in level.indices) {
            checkCancelled()
            for (j in i + 1 until level.size) {
                if (hamming(hashes[i], hashes[j]) == distance && canPair(level[i], level[j])) merger.join(level[i], level[j])
            }
        }
    }
    return merger.groups()
}

/** For each photo, bit d set if it can pair with another at Hamming distance d. */
private fun pairDistances(photos: List<SimilarPhoto>, onProgress: (done: Int, total: Int) -> Unit, checkCancelled: () -> Unit): IntArray {
    val hashes = LongArray(photos.size) { photos[it].dhash }
    val distances = IntArray(photos.size)
    onProgress(0, photos.size)
    for (i in photos.indices) {
        checkCancelled()
        for (j in i + 1 until photos.size) {
            val distance = hamming(hashes[i], hashes[j])
            if (distance <= MAX_HAMMING && canPair(photos[i], photos[j])) {
                distances[i] = distances[i] or (1 shl distance)
                distances[j] = distances[j] or (1 shl distance)
            }
        }
        onProgress(i + 1, photos.size)
    }
    return distances
}
