package com.xocami.keepsift.core.action

import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.CleanupEntry
import com.xocami.keepsift.core.db.DupGroupEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase

/**
 * Drops [removed] from the index and the stored result, as the next scan would, and logs [done] as one
 * cleanup (§5.4, §6). Returns the indexed bytes of [done]. Blocking; call off the main thread.
 */
internal fun forget(db: KeepSiftDatabase, removed: List<Long>, done: List<Long>, action: CleanupAction, ts: Long): Long =
    db.runInTransaction<Long> {
        val sizes = db.mediaIndex().byIds(removed).associate { it.mediaId to it.size }
        val bytes = done.sumOf { sizes[it] ?: 0 }
        db.mediaIndex().delete(removed)
        db.hashCache().delete(removed)
        db.dupGroups().replaceAll(db.dupGroups().all().without(removed.toSet(), sizes))
        if (done.isNotEmpty()) db.cleanupLog().insert(CleanupEntry(ts = ts, action = action, count = done.size, bytes = bytes))
        bytes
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
