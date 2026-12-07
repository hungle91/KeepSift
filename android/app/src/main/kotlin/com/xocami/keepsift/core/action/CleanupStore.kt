package com.xocami.keepsift.core.action

import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.CleanupEntry
import com.xocami.keepsift.core.db.DupGroupEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry

/**
 * The result of the last scan as it was before the cleanups since, and the indexed [sizes] of every photo
 * they removed from it, so that a restore can put its groups back (§5.4). Only valid while [scanAt] is
 * still the time of the last scan.
 */
internal data class Removals(val scanAt: Long, val groups: List<DupGroupEntry>, val sizes: Map<Long, Long>)

private fun KeepSiftDatabase.lastScanAt() = dupGroups().summary()?.completedAt

/** Null once a scan has finished since these removals. */
private fun Removals?.validAt(scanAt: Long?) = this?.takeIf { it.scanAt == scanAt }

/**
 * Drops [removed] from the index and the stored result, as the next scan would, and logs the [done] of
 * them the action took, [bytes] in all, as one cleanup (§5.4, §6). Returns [removals] with [removed] added,
 * or a new one if a scan ran since. Blocking; call off the main thread.
 */
internal fun forget(
    db: KeepSiftDatabase,
    removed: List<Long>,
    done: Int,
    bytes: Long,
    action: CleanupAction,
    ts: Long,
    removals: Removals? = null,
): Removals? = db.runInTransaction<Removals?> {
    val scanAt = db.lastScanAt()
    val base = removals.validAt(scanAt) ?: scanAt?.let { Removals(it, db.dupGroups().all(), emptyMap()) }
    val sizes = db.mediaIndex().byIds(removed).associate { it.mediaId to it.size }
    db.mediaIndex().delete(removed)
    db.hashCache().delete(removed)
    db.dupGroups().replaceAll(db.dupGroups().all().without(removed.toSet(), sizes))
    if (done > 0) db.cleanupLog().insert(CleanupEntry(ts = ts, action = action, count = done, bytes = bytes))
    // What S10 deletes from the trash left the index when it was moved there, so it keeps that size.
    base?.copy(sizes = base.sizes + removed.associateWith { sizes[it] ?: base.sizes[it] ?: 0 })
}

/**
 * Puts [back], the media out of the trash again, into the index without hashes, which the next scan
 * computes (§5.1). While no scan ran since [removals], their groups come back without the photos still gone.
 * Logs the [logged] of them the dialog restored, [bytes] in all, as one restore. Returns what is left of
 * [removals]. Blocking; call off the main thread.
 */
internal fun reinstate(db: KeepSiftDatabase, back: List<MediaEntry>, logged: Int, bytes: Long, ts: Long, removals: Removals?): Removals? =
    db.runInTransaction<Removals?> {
        db.mediaIndex().upsert(back)
        val left = removals.validAt(db.lastScanAt())?.let { it.copy(sizes = it.sizes - back.mapTo(HashSet()) { e -> e.mediaId }) }
        if (left != null && left.sizes != removals?.sizes) {
            db.dupGroups().replaceAll(left.groups.without(left.sizes.keys, left.sizes))
        }
        if (logged > 0) db.cleanupLog().insert(CleanupEntry(ts = ts, action = CleanupAction.RESTORE, count = logged, bytes = bytes))
        left
    }

/**
 * The groups without the [removed] media, whose indexed [sizes] leave the reclaimable bytes. A group left
 * with one photo, or without its kept photo, goes: its reason would describe a photo no longer there.
 */
internal fun List<DupGroupEntry>.without(removed: Set<Long>, sizes: Map<Long, Long>): List<DupGroupEntry> = mapNotNull { group ->
    val gone = group.memberIds.filter(removed::contains)
    val members = group.memberIds.filterNot(removed::contains)
    when {
        gone.isEmpty() -> group
        group.keepId in removed || members.size < 2 -> null
        else -> group.copy(
            memberIds = members,
            // `seconds` stays: the span of the photos left is no longer, so it still holds.
            reasonParams = if ("count" in group.reasonParams) group.reasonParams + ("count" to "${members.size}") else group.reasonParams,
            bytesReclaimable = group.bytesReclaimable - gone.sumOf { sizes[it] ?: 0 },
        )
    }
}
