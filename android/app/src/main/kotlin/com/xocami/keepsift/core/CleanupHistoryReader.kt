package com.xocami.keepsift.core

import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.KeepSiftDatabase

/** S11: every logged cleanup, newest first, and the bytes freed by permanent deletes (§6). Blocking. */
internal fun readHistory(db: KeepSiftDatabase): CleanupHistory = db.runInTransaction<CleanupHistory> {
    val log = db.cleanupLog()
    CleanupHistory(
        freedBytes = log.freedBytes(),
        entries = log.all().map {
            CleanupEntry(
                tsMillis = it.ts,
                kind = when (it.action) {
                    CleanupAction.TRASH -> CleanupKind.TRASH
                    CleanupAction.DELETE_PERMANENTLY -> CleanupKind.DELETE_PERMANENTLY
                    CleanupAction.RESTORE -> CleanupKind.RESTORE
                },
                count = it.count.toLong(),
                bytes = it.bytes,
            )
        },
    )
}
