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

/** The indexed bytes of the media a step logged, and the [Removals] to keep after it. */
internal data class StoreChange(val bytes: Long, val removals: Removals?)

private fun KeepSiftDatabase.lastScanAt() = dupGroups().summary()?.completedAt

/** Null once a scan has finished since these removals. */
private fun Removals?.validAt(scanAt: Long?) = this?.takeIf { it.scanAt == scanAt }

/**
 * Drops [removed] from the index and the stored result, as the next scan would, and logs [done] as one
 * cleanup (§5.4, §6). Adds [removed] to [removals], or to a new one if a scan ran since. Blocking; call off
 * the main thread.
 */
internal fun forget(
    db: KeepSiftDatabase,
    removed: List<Long>,
    done: List<Long>,
    action: CleanupAction,
    ts: Long,
    removals: Removals? = null,
): StoreChange = db.runInTransaction<StoreChange> {
    val scanAt = db.lastScanAt()
    val base = removals.validAt(scanAt) ?: scanAt?.let { Removals(it, db.dupGroups().all(), emptyMap()) }
    val sizes = db.mediaIndex().byIds(removed).associate { it.mediaId to it.size }
    val bytes = done.sumOf { sizes[it] ?: 0 }
    db.mediaIndex().delete(removed)
    db.hashCache().delete(removed)
    db.dupGroups().replaceAll(db.dupGroups().all().without(removed.toSet(), sizes))
    if (done.isNotEmpty()) db.cleanupLog().insert(CleanupEntry(ts = ts, action = action, count = done.size, bytes = bytes))
    StoreChange(bytes, base?.copy(sizes = base.sizes + removed.associateWith { sizes[it] ?: 0 }))
}

/**
 * Puts [back], the photos out of the trash again, into the index without hashes, which the next scan
 * computes (§5.1). While no scan ran since [removals], their groups come back without the photos still gone.
 * Logs [logged] as one restore. Blocking; call off the main thread.
 */
internal fun reinstate(db: KeepSiftDatabase, back: List<MediaEntry>, logged: List<Long>, ts: Long, removals: Removals?): StoreChange =
    db.runInTransaction<StoreChange> {
        db.mediaIndex().upsert(back)
        val sizes = back.associate { it.mediaId to it.size }
        val left = removals.validAt(db.lastScanAt())?.let { it.copy(sizes = it.sizes - sizes.keys) }
        if (left != null && left.sizes != removals?.sizes) {
            db.dupGroups().replaceAll(left.groups.without(left.sizes.keys, left.sizes))
        }
        val bytes = logged.sumOf { sizes[it] ?: 0 }
        if (logged.isNotEmpty()) db.cleanupLog().insert(CleanupEntry(ts = ts, action = CleanupAction.RESTORE, count = logged.size, bytes = bytes))
        StoreChange(bytes, left)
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
