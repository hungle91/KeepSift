package com.xocami.keepsift.core.duplicate

import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.CompressedEntry
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

private const val MINUTE = 60_000L

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class BurstGroupFinderTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun photo(
        id: Long,
        minutes: Long? = 0,
        width: Int = 4000,
        brightness: Double? = 120.0,
        dhash: Long = 0,
    ) {
        db.mediaIndex().upsert(
            listOf(
                MediaEntry(
                    mediaId = id,
                    kind = MediaKind.IMAGE,
                    size = 1000 + id,
                    width = width,
                    height = 3000,
                    dateTaken = minutes?.let { it * MINUTE },
                    dateModified = 10,
                    bucket = "Camera",
                    relativePath = "DCIM/Camera/",
                    isFavorite = false,
                    isScreenshot = false,
                ),
            ),
        )
        db.hashCache().upsert(
            listOf(HashEntry(id, null, null, dhash, 1.0, brightness, dateModified = 10, size = 1000 + id, HASH_VERSION, 0)),
        )
    }

    @Test
    fun `groups burst photos and leaves out dark, undated, unsized, incompletely hashed and unlisted ones`() {
        photo(1)
        photo(2, minutes = 1)
        photo(3, brightness = 39.9)
        photo(4, minutes = null)
        photo(5, width = 0)
        photo(6, brightness = null)
        photo(7, minutes = 2, dhash = -1)
        photo(8)

        val groups = BurstGroupFinder(db).find((1L..7L).toList())

        assertEquals(listOf(listOf(1L, 2L)), groups)
    }

    @Test
    fun `dark photos that look alike stay apart, bright ones at the threshold group`() {
        photo(1, brightness = 40.0)
        photo(2, brightness = 40.0)
        photo(3, brightness = 20.0)
        photo(4, brightness = 20.0)

        assertEquals(listOf(listOf(1L, 2L)), BurstGroupFinder(db).find(listOf(1, 2, 3, 4)))
    }

    @Test
    fun anOriginalAndItsCompressedCopyAreNotPaired() {
        photo(1)
        photo(2)
        photo(3)
        db.compressed().upsert(listOf(CompressedEntry(1, 2, 1001, 10, 0), CompressedEntry(2, 1, 1002, 10, 0)))

        // 3 is not part of the pair, so it still groups with both; with only the pair there is no group.
        assertEquals(listOf(listOf(1L, 2L, 3L)), BurstGroupFinder(db).find(listOf(1, 2, 3)))
        assertEquals(emptyList<List<Long>>(), BurstGroupFinder(db).find(listOf(1, 2)))
    }

    @Test
    fun anEditedPhotoLosesItsMarkAndPairsAgain() {
        photo(1)
        photo(2)
        // 1 was 999 bytes when marked; it is 1001 now.
        db.compressed().upsert(listOf(CompressedEntry(1, 2, 999, 10, 0), CompressedEntry(2, 1, 1002, 10, 0)))

        assertEquals(listOf(listOf(1L, 2L)), BurstGroupFinder(db).find(listOf(1, 2)))
    }
}
