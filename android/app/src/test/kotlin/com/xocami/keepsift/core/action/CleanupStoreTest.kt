package com.xocami.keepsift.core.action

import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.CleanupEntry
import com.xocami.keepsift.core.db.DupGroupEntry
import com.xocami.keepsift.core.db.GroupType
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.db.ScanSummaryEntry
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

class CleanupStoreTest {
    private fun group(id: Long, members: List<Long>, keep: Long = members.first(), bytes: Long = 0) = DupGroupEntry(
        groupId = id,
        type = GroupType.BURST,
        memberIds = members,
        keepId = keep,
        reasonCode = "sharpest",
        reasonParams = mapOf("count" to "${members.size}", "seconds" to "4", "size" to "900"),
        bytesReclaimable = bytes,
    )

    @Test
    fun `a group loses the removed members and their bytes`() {
        val groups = listOf(group(1, listOf(1, 2, 3, 4), bytes = 600))

        val left = groups.without(setOf(2, 4), mapOf(2L to 100L, 4L to 300L))

        assertEquals(
            listOf(
                group(1, listOf(1, 3), bytes = 200).copy(
                    reasonParams = mapOf("count" to "2", "seconds" to "4", "size" to "900"),
                ),
            ),
            left,
        )
    }

    @Test
    fun `a group left with one photo goes`() {
        val groups = listOf(group(1, listOf(1, 2), bytes = 100), group(2, listOf(5, 6), bytes = 50))

        assertEquals(listOf(group(2, listOf(5, 6), bytes = 50)), groups.without(setOf(2), mapOf(2L to 100L)))
    }

    @Test
    fun `a group whose kept photo was removed goes`() {
        val groups = listOf(group(1, listOf(1, 2, 3), keep = 2, bytes = 300))

        assertEquals(emptyList<DupGroupEntry>(), groups.without(setOf(2), mapOf(2L to 100L)))
    }

    @Test
    fun `a removed photo the index no longer knows frees no bytes`() {
        val groups = listOf(group(1, listOf(1, 2, 3), bytes = 300))

        assertEquals(listOf(1L, 2L), groups.without(setOf(3), emptyMap()).map { it.memberIds }.single())
        assertEquals(300L, groups.without(setOf(3), emptyMap()).single().bytesReclaimable)
    }

    @Test
    fun `untouched groups stay as they were`() {
        val groups = listOf(group(1, listOf(1, 2), bytes = 100))

        assertEquals(groups, groups.without(setOf(9), mapOf(9L to 5L)))
    }
}

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class ForgetTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun media(id: Long, size: Long) = MediaEntry(
        mediaId = id,
        kind = MediaKind.IMAGE,
        size = size,
        width = 4000,
        height = 3000,
        dateTaken = null,
        dateModified = 10,
        bucket = "Camera",
        relativePath = "DCIM/Camera/",
        isFavorite = false,
        isScreenshot = false,
    )

    private fun group(members: List<Long>, bytes: Long) = DupGroupEntry(
        type = GroupType.EXACT,
        memberIds = members,
        keepId = members.first(),
        reasonCode = "earliest",
        reasonParams = mapOf("count" to "${members.size}"),
        bytesReclaimable = bytes,
    )

    @Test
    fun `moved and vanished photos leave the result and only the moved ones are logged`() {
        db.mediaIndex().upsert(listOf(media(1, 100), media(2, 200), media(3, 300), media(4, 400)))
        db.dupGroups().insert(listOf(group(listOf(1, 2, 3), 500), group(listOf(4, 5), 50)))

        forget(db, removed = listOf(2, 5), done = 1, bytes = 200, CleanupAction.TRASH, ts = 77)

        assertEquals(listOf(1L, 3L, 4L), db.mediaIndex().all().map { it.mediaId }.sorted())
        val left = db.dupGroups().all().single()
        assertEquals(listOf(1L, 3L), left.memberIds)
        assertEquals(300L, left.bytesReclaimable)
        assertEquals(listOf(CleanupEntry(id = 1, ts = 77, action = CleanupAction.TRASH, count = 1, bytes = 200)), db.cleanupLog().all())
    }

    @Test
    fun `nothing moved writes no log line`() {
        db.mediaIndex().upsert(listOf(media(1, 100)))

        forget(db, removed = listOf(1), done = 0, bytes = 0, CleanupAction.TRASH, ts = 77)

        assertEquals(emptyList<CleanupEntry>(), db.cleanupLog().all())
    }

    @Test
    fun `media the index no longer has is logged with the bytes MediaStore gave`() {
        forget(db, removed = listOf(8, 9), done = 2, bytes = 640, CleanupAction.DELETE_PERMANENTLY, ts = 77)

        assertEquals(
            listOf(CleanupEntry(id = 1, ts = 77, action = CleanupAction.DELETE_PERMANENTLY, count = 2, bytes = 640)),
            db.cleanupLog().all(),
        )
    }

    private fun scanned(at: Long) = db.dupGroups().upsertSummary(ScanSummaryEntry(completedAt = at, scannedCount = 4, skippedCount = 0))

    @Test
    fun `a restore puts the photos back in the index and their groups back in the result`() {
        db.mediaIndex().upsert(listOf(media(1, 100), media(2, 200), media(3, 300), media(4, 400)))
        db.dupGroups().insert(listOf(group(listOf(1, 2, 3), 500), group(listOf(4, 1), 100)))
        scanned(at = 5)
        val trashed = forget(db, removed = listOf(2, 3), done = 2, bytes = 500, CleanupAction.TRASH, ts = 77)

        val left = reinstate(db, back = listOf(media(2, 200)), logged = 1, bytes = 200, ts = 88, trashed)

        assertEquals(listOf(1L, 2L, 4L), db.mediaIndex().all().map { it.mediaId }.sorted())
        assertEquals(
            listOf(listOf(1L, 2L) to 200L, listOf(4L, 1L) to 100L),
            db.dupGroups().all().map { it.memberIds to it.bytesReclaimable },
        )
        assertEquals(mapOf("count" to "2"), db.dupGroups().all().first().reasonParams)
        assertEquals(CleanupEntry(id = 2, ts = 88, action = CleanupAction.RESTORE, count = 1, bytes = 200), db.cleanupLog().all().first())
        assertEquals(mapOf(3L to 300L), left!!.sizes)
    }

    @Test
    fun `a restore after a later scan leaves its result alone`() {
        db.mediaIndex().upsert(listOf(media(1, 100), media(2, 200)))
        db.dupGroups().insert(listOf(group(listOf(1, 2), 200)))
        scanned(at = 5)
        val trashed = forget(db, removed = listOf(2), done = 1, bytes = 200, CleanupAction.TRASH, ts = 77)
        scanned(at = 6)

        val left = reinstate(db, back = listOf(media(2, 200)), logged = 1, bytes = 200, ts = 88, trashed)

        assertEquals(listOf(1L, 2L), db.mediaIndex().all().map { it.mediaId }.sorted())
        assertEquals(emptyList<DupGroupEntry>(), db.dupGroups().all())
        assertEquals(null, left)
    }

    @Test
    fun `cleanups after one scan add up, so a restore keeps out what is still gone`() {
        db.mediaIndex().upsert(listOf(media(1, 100), media(2, 200), media(3, 300)))
        db.dupGroups().insert(listOf(group(listOf(1, 2, 3), 500)))
        scanned(at = 5)
        val first = forget(db, removed = listOf(2), done = 1, bytes = 200, CleanupAction.DELETE_PERMANENTLY, ts = 77)
        val second = forget(db, removed = listOf(1), done = 1, bytes = 100, CleanupAction.TRASH, ts = 78, first)

        reinstate(db, back = listOf(media(1, 100)), logged = 1, bytes = 100, ts = 88, second)

        assertEquals(listOf(listOf(1L, 3L) to 300L), db.dupGroups().all().map { it.memberIds to it.bytesReclaimable })
    }

    @Test
    fun `a photo deleted from the trash keeps the size it left its group with`() {
        db.mediaIndex().upsert(listOf(media(1, 100), media(2, 200), media(3, 300)))
        db.dupGroups().insert(listOf(group(listOf(1, 2, 3), 500)))
        scanned(at = 5)
        val trashed = forget(db, removed = listOf(2, 3), done = 2, bytes = 500, CleanupAction.TRASH, ts = 77)
        // 2 is in the trash, so no longer indexed.
        val deleted = forget(db, removed = listOf(2), done = 1, bytes = 200, CleanupAction.DELETE_PERMANENTLY, ts = 78, trashed)

        reinstate(db, back = listOf(media(3, 300)), logged = 1, bytes = 300, ts = 88, deleted)

        assertEquals(listOf(listOf(1L, 3L) to 300L), db.dupGroups().all().map { it.memberIds to it.bytesReclaimable })
    }

    @Test
    fun `a restored video is logged with the bytes MediaStore gave`() {
        reinstate(db, back = listOf(media(7, 640).copy(kind = MediaKind.VIDEO)), logged = 1, bytes = 640, ts = 88, removals = null)

        assertEquals(listOf(MediaKind.VIDEO), db.mediaIndex().all().map { it.kind })
        assertEquals(listOf(CleanupEntry(id = 1, ts = 88, action = CleanupAction.RESTORE, count = 1, bytes = 640)), db.cleanupLog().all())
    }

    @Test
    fun `a photo restored by hand is indexed but not logged`() {
        reinstate(db, back = listOf(media(1, 100)), logged = 0, bytes = 0, ts = 88, removals = null)

        assertEquals(listOf(1L), db.mediaIndex().all().map { it.mediaId })
        assertEquals(emptyList<CleanupEntry>(), db.cleanupLog().all())
    }
}
