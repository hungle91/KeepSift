package com.xocami.keepsift.core

import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.KeepSiftDatabase
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class CleanupHistoryReaderTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun log(ts: Long, action: CleanupAction, count: Int, bytes: Long) =
        db.cleanupLog().insert(com.xocami.keepsift.core.db.CleanupEntry(ts = ts, action = action, count = count, bytes = bytes))

    @Test
    fun emptyLogHasNothingFreed() {
        assertEquals(CleanupHistory(0, emptyList()), readHistory(db))
    }

    @Test
    fun freedCountsOnlyPermanentDeletesAndEntriesComeNewestFirst() {
        log(1, CleanupAction.TRASH, 7, 310)
        log(2, CleanupAction.DELETE_PERMANENTLY, 24, 640)
        log(3, CleanupAction.RESTORE, 1, 4)
        log(4, CleanupAction.DELETE_PERMANENTLY, 3, 2800)

        val history = readHistory(db)

        assertEquals(3440L, history.freedBytes)
        assertEquals(
            listOf(
                CleanupEntry(4, CleanupKind.DELETE_PERMANENTLY, 3, 2800),
                CleanupEntry(3, CleanupKind.RESTORE, 1, 4),
                CleanupEntry(2, CleanupKind.DELETE_PERMANENTLY, 24, 640),
                CleanupEntry(1, CleanupKind.TRASH, 7, 310),
            ),
            history.entries,
        )
    }
}
