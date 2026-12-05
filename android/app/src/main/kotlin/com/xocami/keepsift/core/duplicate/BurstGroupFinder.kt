package com.xocami.keepsift.core.duplicate

import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.KeepSiftDatabase

// Calibrated on the synthetic set (§5.3, docs/DHASH_CALIBRATION.md); [HYP] until checked on real photos.
internal const val BURST_WINDOW_MS = 30 * 60 * 1000L

/** Finds burst groups among photos `ThumbnailHasher` has hashed (§5.3 stage 2, standard scan). */
class BurstGroupFinder(private val db: KeepSiftDatabase) {
    /**
     * Blocking; call off the main thread. [ids] are the photos given to `ThumbnailHasher`. Returns
     * groups of at least two ids, each sorted, ordered by first id.
     */
    fun find(ids: List<Long>): List<List<Long>> {
        val index = db.mediaIndex().all().associateBy { it.mediaId }
        val hashes = db.hashCache().valid(HASH_VERSION).associateBy { it.mediaId }
        val photos = ids.distinct().mapNotNull { id -> index[id]?.let { similarPhoto(it, hashes[id]) } }
        return similarGroups(burstPairs(photos))
    }
}

/**
 * The pairs that [canPair] among dated photos taken at most [BURST_WINDOW_MS] apart (§5.3 step 3);
 * [compare] sees every pair in the window and no other.
 */
internal fun burstPairs(
    photos: List<SimilarPhoto>,
    compare: (SimilarPhoto, SimilarPhoto) -> Boolean = ::canPair,
): List<Pair<SimilarPhoto, SimilarPhoto>> {
    val dated = photos.mapNotNull { p -> p.dateTaken?.let { it to p } }.sortedWith(compareBy({ it.first }, { it.second.id }))
    return buildList {
        for (i in dated.indices) {
            var j = i + 1
            while (j < dated.size && dated[j].first - dated[i].first <= BURST_WINDOW_MS) {
                val (a, b) = dated[i].second to dated[j++].second
                if (compare(a, b)) add(a to b)
            }
        }
    }
}
