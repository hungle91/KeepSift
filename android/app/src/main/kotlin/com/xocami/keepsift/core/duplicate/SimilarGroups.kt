package com.xocami.keepsift.core.duplicate

import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.MediaEntry
import kotlin.math.max
import kotlin.math.min
import kotlin.math.sign

// Calibrated on the synthetic set (§5.3, docs/DHASH_CALIBRATION.md); [HYP] until checked on real photos.
internal const val MAX_HAMMING = 6
internal const val DARK_BRIGHTNESS = 40.0

// [DECISION] §5.3 step 4–5.
internal const val MAX_ASPECT_RATIO = 1.1
internal const val MAX_GROUP_SIZE = 30
internal const val MAX_GROUP_DIAMETER = 2 * MAX_HAMMING

/** A photo stage 2 can compare (§5.3). */
data class SimilarPhoto(val id: Long, val dhash: Long, val width: Int, val height: Int, val dateTaken: Long?)

/** Null for a photo stage 2 leaves out: no stage 2 values, unknown size, or dark (§5.3 step 1, 4). */
internal fun similarPhoto(entry: MediaEntry, hashes: HashEntry?): SimilarPhoto? {
    val dhash = hashes?.dhash ?: return null
    val brightness = hashes.brightness ?: return null
    if (hashes.sharpness == null || brightness < DARK_BRIGHTNESS) return null
    if (entry.width <= 0 || entry.height <= 0) return null
    return SimilarPhoto(entry.mediaId, dhash, entry.width, entry.height, entry.dateTaken)
}

/** Hamming ≤ T, same orientation, and aspect ratios within [MAX_ASPECT_RATIO] of each other (§5.3 step 4). */
internal fun canPair(a: SimilarPhoto, b: SimilarPhoto): Boolean = hamming(a.dhash, b.dhash) <= MAX_HAMMING && sameShape(a, b)

private fun sameShape(a: SimilarPhoto, b: SimilarPhoto): Boolean {
    if ((a.width - a.height).sign != (b.width - b.height).sign) return false
    val ratioA = a.width.toDouble() / a.height
    val ratioB = b.width.toDouble() / b.height
    return max(ratioA, ratioB) / min(ratioA, ratioB) <= MAX_ASPECT_RATIO
}

/** Whether [a] and [b] may share a group, even if neither pairs with the other directly. */
private fun fitTogether(a: SimilarPhoto, b: SimilarPhoto) = hamming(a.dhash, b.dhash) <= MAX_GROUP_DIAMETER && sameShape(a, b)

/**
 * Groups of at least two ids, each sorted, ordered by first id (§5.3 step 5). Pairs that [canPair] join
 * closest first; two groups merge only if the result has at most [MAX_GROUP_SIZE] photos and every two
 * of them [fitTogether], so a chain of slowly changing photos or shapes is cut.
 */
internal fun similarGroups(candidates: List<Pair<SimilarPhoto, SimilarPhoto>>): List<List<Long>> {
    val edges = candidates
        .filter { (a, b) -> canPair(a, b) }
        .map { (a, b) -> Triple(hamming(a.dhash, b.dhash), minOf(a, b, compareBy { it.id }), maxOf(a, b, compareBy { it.id })) }
        .sortedWith(compareBy({ it.first }, { it.second.id }, { it.third.id }))
    val groupOf = mutableMapOf<Long, MutableList<SimilarPhoto>>()
    fun group(photo: SimilarPhoto) = groupOf.getOrPut(photo.id) { mutableListOf(photo) }

    for ((_, a, b) in edges) {
        val ga = group(a)
        val gb = group(b)
        if (ga === gb || ga.size + gb.size > MAX_GROUP_SIZE) continue
        if (!ga.all { x -> gb.all { y -> fitTogether(x, y) } }) continue
        val (into, from) = if (ga.size >= gb.size) ga to gb else gb to ga
        into += from
        from.forEach { groupOf[it.id] = into }
    }
    return groupOf.values.distinct()
        .filter { it.size >= 2 }
        .map { group -> group.map { it.id }.sorted() }
        .sortedBy { it.first() }
}
