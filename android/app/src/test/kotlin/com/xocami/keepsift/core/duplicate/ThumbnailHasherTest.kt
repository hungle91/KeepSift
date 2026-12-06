package com.xocami.keepsift.core.duplicate

import android.os.CancellationSignal
import android.os.OperationCanceledException
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.IOException
import java.util.Collections
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class ThumbnailHasherTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    private val loaded: MutableList<Long> = Collections.synchronizedList(mutableListOf())
    private val thumbnails = mutableMapOf<Long, (CancellationSignal) -> Thumbnail>()
    private val hasher = ThumbnailHasher(db) { id, signal ->
        loaded += id
        (thumbnails[id] ?: { fallingGradient() })(signal)
    }

    @After
    fun close() = db.close()

    private fun gray(v: Int) = (0xFF shl 24) or (v shl 16) or (v shl 8) or v

    // dHash -1 (every pixel brighter than its right neighbour), mean luma 175, Laplacian 0.
    private fun fallingGradient() = Thumbnail(IntArray(9 * 8) { gray(255 - it % 9 * 20) }, 9, 8)

    private fun photos(ids: LongRange) = db.mediaIndex().upsert(
        ids.map {
            MediaEntry(
                mediaId = it,
                kind = MediaKind.IMAGE,
                size = 1000,
                width = 4000,
                height = 3000,
                dateTaken = null,
                dateModified = 10,
                bucket = "Camera",
                relativePath = "DCIM/Camera/",
                isFavorite = false,
                isScreenshot = false,
            )
        },
    )

    private fun rows() = db.hashCache().valid(HASH_VERSION).associateBy { it.mediaId }

    private fun row(id: Long, sha1: String?, dhash: Long?, sharpness: Double?, brightness: Double?) =
        HashEntry(id, sha1, sha1, dhash, sharpness, brightness, dateModified = 10, size = 1000, HASH_VERSION, computedAt = 0)

    @Test
    fun `stores dHash, sharpness and brightness from the thumbnail`() {
        photos(1L..1L)

        assertEquals(emptySet<Long>(), hasher.hash(listOf(1)))

        val row = rows().getValue(1)
        assertEquals(-1L, row.dhash)
        assertEquals(0.0, row.sharpness!!, 1e-9)
        assertEquals(175.0, row.brightness!!, 1e-9)
    }

    @Test
    fun `keeps the stage 1 hashes of a valid row`() {
        photos(1L..1L)
        db.hashCache().upsert(listOf(row(1, sha1 = "abc", dhash = null, sharpness = null, brightness = null)))

        hasher.hash(listOf(1))

        val row = rows().getValue(1)
        assertEquals("abc", row.sha1Quick)
        assertEquals("abc", row.sha1Full)
        assertEquals(-1L, row.dhash)
    }

    @Test
    fun `a complete valid row is not loaded again, an incomplete one is`() {
        photos(1L..2L)
        db.hashCache().upsert(
            listOf(
                row(1, sha1 = null, dhash = 5, sharpness = 1.0, brightness = 90.0),
                row(2, sha1 = null, dhash = 5, sharpness = 1.0, brightness = null),
            ),
        )

        hasher.hash(listOf(1, 2))

        assertEquals(listOf(2L), loaded.toList())
        assertEquals(5L, rows().getValue(1).dhash)
        assertEquals(-1L, rows().getValue(2).dhash)
    }

    @Test
    fun `an unreadable or empty thumbnail is skipped and cached nowhere`() {
        photos(1L..3L)
        thumbnails[2] = { throw IOException("no thumbnail") }
        thumbnails[3] = { Thumbnail(IntArray(0), 0, 0) }

        assertEquals(setOf(2L, 3L), hasher.hash(listOf(1, 2, 3)))
        assertEquals(setOf(1L), rows().keys)
    }

    @Test
    fun `an unexpected error is not swallowed`() {
        photos(1L..3L)
        thumbnails[2] = { throw IllegalStateException("bug") }

        assertThrows(IllegalStateException::class.java) { hasher.hash(listOf(1, 2, 3)) }
        assertTrue(2L !in rows().keys)
    }

    @Test
    fun `a cancel stops every running load and keeps finished rows whole`() {
        photos(1L..50L)
        // Like loadThumbnail, which hands its signal to the provider: one listener per signal.
        for (id in 6L..50L) {
            thumbnails[id] = { signal ->
                val fired = CountDownLatch(1)
                signal.setOnCancelListener { fired.countDown() }
                check(fired.await(2, TimeUnit.SECONDS)) { "load $id was never cancelled" }
                throw OperationCanceledException()
            }
        }
        val cancel = CancellationSignal()
        var callerHeard = false
        cancel.setOnCancelListener { callerHeard = true }

        assertThrows(OperationCanceledException::class.java) {
            hasher.hash((1L..50L).toList(), cancel) { done, _ -> if (done == 5) cancel.cancel() }
        }
        assertTrue(callerHeard)
        assertEquals((1L..5L).toSet(), rows().keys)
        assertTrue(rows().values.all { it.dhash != null && it.sharpness != null && it.brightness != null })
        thumbnails.clear()
        loaded.clear()

        assertEquals(emptySet<Long>(), hasher.hash((1L..50L).toList()))
        assertEquals((6L..50L).toSet(), loaded.toSet())
    }

    @Test
    fun `rows are written in batches of 200 as progress goes`() {
        photos(1L..450L)
        val rowsAt = mutableMapOf<Int, Int>()

        hasher.hash((1L..450L).toList()) { done, total ->
            assertEquals(450, total)
            if (done in setOf(0, 199, 200, 450)) rowsAt[done] = rows().size
        }

        assertEquals(mapOf(0 to 0, 199 to 0, 200 to 200, 450 to 400), rowsAt)
        assertEquals(450, rows().size)
    }
}
