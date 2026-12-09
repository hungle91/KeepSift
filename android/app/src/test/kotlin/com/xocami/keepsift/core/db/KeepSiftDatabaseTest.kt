package com.xocami.keepsift.core.db

import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class KeepSiftDatabaseTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun media(id: Long, size: Long = 100, dateModified: Long = 10) = MediaEntry(
        mediaId = id,
        kind = MediaKind.IMAGE,
        size = size,
        width = 4000,
        height = 3000,
        dateTaken = null,
        dateModified = dateModified,
        bucket = "Camera",
        relativePath = "DCIM/Camera/",
        isFavorite = true,
        isScreenshot = false,
    )

    private fun hash(id: Long, version: Int = 1) = HashEntry(
        mediaId = id,
        sha1Quick = "quick$id",
        sha1Full = null,
        dhash = Long.MIN_VALUE,
        sharpness = 1.5,
        brightness = 90.0,
        dateModified = 10,
        size = 100,
        hashVersion = version,
        computedAt = 20,
    )

    @Test
    fun mediaIndexUpsertsAndDeletes() {
        val dao = db.mediaIndex()
        dao.upsert(listOf(media(1), media(2)))
        dao.upsert(listOf(media(2, size = 200)))
        assertEquals(setOf(media(1), media(2, size = 200)), dao.all().toSet())

        // More ids than SQLite on Android 11 accepts in one statement.
        dao.delete((2L..2000L).toList())
        assertEquals(listOf(media(1)), dao.all())
    }

    @Test
    fun hashCacheReturnsOnlyValidRows() {
        db.mediaIndex().upsert(listOf(media(1), media(2, size = 101), media(3, dateModified = 11), media(4)))
        val dao = db.hashCache()
        // 5 is gone from the index.
        dao.upsert(listOf(hash(1), hash(2), hash(3), hash(4, version = 0), hash(5)))

        assertEquals(listOf(hash(1)), dao.valid(hashVersion = 1))

        dao.delete(listOf(1))
        assertEquals(emptyList<HashEntry>(), dao.valid(hashVersion = 1))
    }

    @Test
    fun dupGroupsAreReplacedAndSortedByReclaimableBytes() {
        val small = DupGroupEntry(
            type = GroupType.EXACT,
            memberIds = listOf(1, 2),
            keepId = 1,
            reasonCode = "sharpest",
            reasonParams = mapOf("count" to "2", "name" to "a,b\"c"),
            bytesReclaimable = 10,
        )
        val big = small.copy(type = GroupType.SIMILAR, reasonParams = emptyMap(), bytesReclaimable = 99)
        val dao = db.dupGroups()
        dao.replaceAll(listOf(small.copy(keepId = 2)))
        dao.replaceAll(listOf(small, big))

        val stored = dao.all()
        assertEquals(listOf(big, small), stored.map { it.copy(groupId = 0) })
        assertEquals(2, stored.map { it.groupId }.toSet().size)
    }

    @Test
    fun cleanupLogListsNewestFirst() {
        val first = CleanupEntry(ts = 1, action = CleanupAction.TRASH, count = 3, bytes = 300)
        val second = CleanupEntry(ts = 2, action = CleanupAction.DELETE_PERMANENTLY, count = 1, bytes = 50)
        val dao = db.cleanupLog()
        dao.insert(first)
        dao.insert(second)

        assertEquals(listOf(second, first), dao.all().map { it.copy(id = 0) })
    }

    @Test
    fun compressedKeepsMarksOfUnchangedPhotosWithBothHalves() {
        db.mediaIndex().upsert(listOf(media(1), media(2), media(3), media(4, size = 7)))
        val dao = db.compressed()
        dao.upsert(
            listOf(
                CompressedEntry(1, 2, size = 100, dateModified = 10, ts = 0),
                CompressedEntry(2, 1, size = 100, dateModified = 10, ts = 0),
                // 3 was edited after it was marked, so its mark and its pair 4's pairing go.
                CompressedEntry(3, 4, size = 100, dateModified = 9, ts = 0),
                CompressedEntry(4, 3, size = 7, dateModified = 10, ts = 0),
            ),
        )

        assertEquals(setOf(1L, 2L, 4L), dao.valid().map { it.mediaId }.toSet())
        assertEquals(mapOf(1L to 2L, 2L to 1L), dao.pairs())
    }
}
