package com.xocami.keepsift.core.duplicate

import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import kotlin.math.max
import kotlin.math.min
import kotlin.math.sign

// Calibrated on the synthetic set (§5.3, docs/DHASH_CALIBRATION.md); [HYP] until checked on real photos.
internal const val MAX_HAMMING = 6

// Pro lowers T no further than this; above MAX_HAMMING the set starts to pair different photos.
internal const val MIN_HAMMING = 4
internal const val DARK_BRIGHTNESS = 40.0

// [DECISION] §5.3 step 4–5.
internal const val MAX_ASPECT_RATIO = 1.1
internal const val MAX_GROUP_SIZE = 30

/** A photo stage 2 can compare (§5.3). */
data class SimilarPhoto(
    val id: Long,
    val dhash: Long,
    val width: Int,
    val height: Int,
    val dateTaken: Long?,
    /** The other half of a compressed pair (§5.5); the two never pair. */
    val pairId: Long? = null,
)

/** Null for a photo stage 2 leaves out: no stage 2 values, unknown size, or dark (§5.3 step 1, 4). */
internal fun similarPhoto(entry: MediaEntry, hashes: HashEntry?, pairId: Long? = null): SimilarPhoto? {
    val dhash = hashes?.dhash ?: return null
    val brightness = hashes.brightness ?: return null
    if (hashes.sharpness == null || brightness < DARK_BRIGHTNESS) return null
    if (entry.width <= 0 || entry.height <= 0) return null
    return SimilarPhoto(entry.mediaId, dhash, entry.width, entry.height, entry.dateTaken, pairId)
}

/** The photos of [ids] stage 2 can compare, as the index and `hash_cache` have them now. */
internal fun comparablePhotos(db: KeepSiftDatabase, ids: List<Long>): List<SimilarPhoto> {
    val index = db.mediaIndex().all().associateBy { it.mediaId }
    val hashes = db.hashCache().valid(HASH_VERSION).associateBy { it.mediaId }
    val pairs = db.compressed().pairs()
    return ids.distinct().mapNotNull { id -> index[id]?.let { similarPhoto(it, hashes[id], pairs[id]) } }
}

/**
 * Hamming ≤ T, same orientation, and aspect ratios within [MAX_ASPECT_RATIO] of each other, for two
 * photos that are not an original and its compressed copy (§5.3 step 4).
 */
internal fun canPair(a: SimilarPhoto, b: SimilarPhoto, maxHamming: Int = MAX_HAMMING): Boolean =
    hamming(a.dhash, b.dhash) <= maxHamming && sameShape(a, b) && a.pairId != b.id

private fun sameShape(a: SimilarPhoto, b: SimilarPhoto): Boolean {
    if ((a.width - a.height).sign != (b.width - b.height).sign) return false
    val ratioA = a.width.toDouble() / a.height
    val ratioB = b.width.toDouble() / b.height
    return max(ratioA, ratioB) / min(ratioA, ratioB) <= MAX_ASPECT_RATIO
}

/** Whether [a] and [b] may share a group, even if neither pairs with the other directly; never an original and its copy. */
private fun fitTogether(a: SimilarPhoto, b: SimilarPhoto, maxHamming: Int) =
    hamming(a.dhash, b.dhash) <= 2 * maxHamming && sameShape(a, b) && a.pairId != b.id && b.pairId != a.id

/**
 * Groups of at least two ids, each sorted, ordered by first id (§5.3 step 5). Pairs that [canPair] join
 * closest first, then by lower id, then by higher id.
 */
internal fun similarGroups(candidates: List<Pair<SimilarPhoto, SimilarPhoto>>, maxHamming: Int = MAX_HAMMING): List<List<Long>> {
    val edges = candidates
        .filter { (a, b) -> canPair(a, b, maxHamming) }
        .map { (a, b) -> Triple(hamming(a.dhash, b.dhash), minOf(a, b, compareBy { it.id }), maxOf(a, b, compareBy { it.id })) }
        .sortedWith(compareBy({ it.first }, { it.second.id }, { it.third.id }))
    val merger = GroupMerger(maxHamming)
    for ((_, a, b) in edges) merger.join(a, b)
    return merger.groups()
}

/**
 * Builds groups from pairs that [canPair], which the caller gives in the order of [similarGroups]. Two
 * groups merge only if the result has at most [MAX_GROUP_SIZE] photos and every two of them
 * [fitTogether], so a chain of slowly changing photos or shapes is cut.
 */
internal class GroupMerger(private val maxHamming: Int = MAX_HAMMING) {
    private val groupOf = mutableMapOf<Long, MutableList<SimilarPhoto>>()

    private fun group(photo: SimilarPhoto) = groupOf.getOrPut(photo.id) { mutableListOf(photo) }

    fun join(a: SimilarPhoto, b: SimilarPhoto) {
        val ga = group(a)
        val gb = group(b)
        if (ga === gb || ga.size + gb.size > MAX_GROUP_SIZE) return
        if (!ga.all { x -> gb.all { y -> fitTogether(x, y, maxHamming) } }) return
        val (into, from) = if (ga.size >= gb.size) ga to gb else gb to ga
        into += from
        from.forEach { groupOf[it.id] = into }
    }

    /** Groups of at least two ids, each sorted, ordered by first id. */
    fun groups(): List<List<Long>> = groupOf.values.distinct()
        .filter { it.size >= 2 }
        .map { group -> group.map { it.id }.sorted() }
        .sortedBy { it.first() }
}
