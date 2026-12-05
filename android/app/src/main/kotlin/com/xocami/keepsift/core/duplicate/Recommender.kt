package com.xocami.keepsift.core.duplicate

import com.xocami.keepsift.core.db.GroupType
import com.xocami.keepsift.core.db.MediaEntry

/** [sharpness] is null when stage 2 has not hashed the photo, as for exact copies that are not the representative. */
class GroupMember(val entry: MediaEntry, val sharpness: Double?)

/** The reason codes of §5.3, each with its ARB key in Flutter; [code] is what is stored and sent. */
enum class ReasonCode(val code: String) {
    FAVORITE("favorite"),
    ORIGINAL("original"),
    HIGHEST_RESOLUTION("highest_resolution"),
    SHARPEST("sharpest"),
    LARGEST("largest"),
    EARLIEST("earliest"),
}

data class Recommendation(val keepId: Long, val reason: ReasonCode, val reasonParams: Map<String, String>)

private class Step(val reason: ReasonCode, val narrow: (List<GroupMember>) -> List<GroupMember>)

// [DECISION] Below this ratio to the runner-up, resolution or sharpness is too close to call.
internal const val CLEAR_MARGIN = 1.1

private val FAVORITE = Step(ReasonCode.FAVORITE) { it.keepBest { m -> if (m.entry.isFavorite) 1.0 else 0.0 } }
private val ORIGINAL = Step(ReasonCode.ORIGINAL) { it.keepBest { m -> if (m.entry.isCameraOriginal()) 1.0 else 0.0 } }
private val RESOLUTION = Step(ReasonCode.HIGHEST_RESOLUTION) { it.keepClearlyBest { m -> m.entry.width.toDouble() * m.entry.height } }
private val SHARPNESS = Step(ReasonCode.SHARPEST) { remaining ->
    if (remaining.any { it.sharpness == null }) remaining else remaining.keepClearlyBest { it.sharpness!! }
}
private val SIZE = Step(ReasonCode.LARGEST) { it.keepBest { m -> m.entry.size.toDouble() } }

/** §5.3. The reason is the first step that leaves a photo out, so it holds against the whole group. */
fun recommend(type: GroupType, members: List<GroupMember>): Recommendation {
    require(members.isNotEmpty())
    // Exact copies share resolution, sharpness and size, and only the representative has sharpness.
    val steps = if (type == GroupType.EXACT) listOf(FAVORITE, ORIGINAL) else listOf(FAVORITE, ORIGINAL, RESOLUTION, SHARPNESS, SIZE)
    var remaining = members
    var reason: ReasonCode? = null
    for (step in steps) {
        val kept = step.narrow(remaining)
        if (reason == null && kept.size < remaining.size) reason = step.reason
        remaining = kept
    }
    val keeper = remaining.minWith(compareBy<GroupMember, Long?>(nullsLast()) { it.entry.dateTaken }.thenBy { it.entry.mediaId })
    val params = buildMap {
        put("count", members.size.toString())
        put("size", keeper.entry.size.toString())
        if (type == GroupType.BURST) put("seconds", burstSeconds(members).toString())
        if (reason == ReasonCode.ORIGINAL) put("bucket", keeper.entry.bucket ?: "DCIM")
    }
    return Recommendation(keeper.entry.mediaId, reason ?: ReasonCode.EARLIEST, params)
}

private fun burstSeconds(members: List<GroupMember>): Long {
    val taken = members.mapNotNull { it.entry.dateTaken }
    val spanMs = if (taken.isEmpty()) 0 else taken.max() - taken.min()
    return maxOf(1, (spanMs + 999) / 1000)
}

private fun List<GroupMember>.keepBest(value: (GroupMember) -> Double): List<GroupMember> {
    val best = maxOf(value)
    return filter { value(it) == best }
}

private fun List<GroupMember>.keepClearlyBest(value: (GroupMember) -> Double): List<GroupMember> {
    val best = maxOf(value)
    val runnerUp = map(value).filter { it < best }.maxOrNull() ?: return this
    // Divide rather than multiply: 100 * 1.1 rounds above 110, best / runnerUp rounds to 1.1 itself.
    return if (best / runnerUp >= CLEAR_MARGIN) filter { value(it) == best } else this
}

private fun MediaEntry.isCameraOriginal() = relativePath?.startsWith("DCIM/") == true
