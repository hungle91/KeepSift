package com.xocami.keepsift.core.duplicate

import android.os.CancellationSignal
import android.os.OperationCanceledException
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
import org.junit.Assert.assertThrows
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

private const val DAY = 24 * 60 * 60 * 1000L

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class SimilarGroupFinderTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun photo(
        id: Long,
        days: Long? = 0,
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
                    dateTaken = days?.let { it * DAY },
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
    fun `groups photos taken years apart and undated ones, and leaves out dark, unsized, incompletely hashed and unlisted ones`() {
        photo(1)
        photo(2, days = 900)
        photo(3, days = null)
        photo(4, brightness = 39.9)
        photo(5, width = 0)
        photo(6, brightness = null)
        photo(7, dhash = -1)
        photo(8)

        val groups = SimilarGroupFinder(db).find((1L..7L).toList())

        assertEquals(listOf(listOf(1L, 2L, 3L)), groups)
    }

    @Test
    fun `a cancelled signal stops it`() {
        photo(1)
        photo(2)
        val cancel = CancellationSignal().apply { cancel() }

        assertThrows(OperationCanceledException::class.java) { SimilarGroupFinder(db).find(listOf(1, 2), cancel) }
    }

    @Test
    fun anOriginalAndItsCompressedCopyAreNotPaired() {
        photo(1, days = null)
        photo(2, days = null)
        db.compressed().upsert(listOf(CompressedEntry(1, 2, 1001, 10, 0), CompressedEntry(2, 1, 1002, 10, 0)))

        assertEquals(emptyList<List<Long>>(), SimilarGroupFinder(db).find(listOf(1, 2)))
    }
}
