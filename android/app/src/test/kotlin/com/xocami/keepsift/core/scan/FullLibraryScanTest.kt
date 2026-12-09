package com.xocami.keepsift.core.scan

import android.os.CancellationSignal
import android.os.OperationCanceledException
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.GroupType
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.duplicate.ExactGroupFinder
import com.xocami.keepsift.core.duplicate.Thumbnail
import com.xocami.keepsift.core.duplicate.ThumbnailHasher
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.FileInputStream
import java.io.FileNotFoundException
import java.nio.channels.FileChannel
import kotlin.io.path.createTempFile

private const val HOUR = 3_600_000L

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class FullLibraryScanTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    private val library = mutableListOf<MediaEntry>()
    private val files = mutableMapOf<Long, ByteArray>()
    private val thumbnails = mutableMapOf<Long, Thumbnail>()
    private val loaded = mutableListOf<Long>()

    private val scan = FullLibraryScan(
        db = db,
        refreshIndex = { _, onProgress ->
            onProgress(0, library.size)
            db.mediaIndex().upsert(library)
            library.indices.forEach { onProgress(it + 1, library.size) }
            emptyMap()
        },
        exact = ExactGroupFinder(db) { id -> channel(files[id] ?: throw FileNotFoundException("$id")) },
        hasher = ThumbnailHasher(db) { id, _ ->
            synchronized(loaded) { loaded += id }
            thumbnails[id] ?: fallingGradient()
        },
        now = { 1234 },
    )

    @After
    fun close() = db.close()

    private fun gray(v: Int) = (0xFF shl 24) or (v shl 16) or (v shl 8) or v

    // dHash -1, mean luma 175, Laplacian 0.
    private fun fallingGradient() = Thumbnail(IntArray(9 * 8) { gray(255 - it % 9 * 20) }, 9, 8)

    // The same dHash as [fallingGradient], with a checkerboard ripple that makes it sharper.
    private fun sharpGradient() = Thumbnail(IntArray(9 * 8) { gray(250 - it % 9 * 20 + if ((it % 9 + it / 9) % 2 == 0) 5 else -5) }, 9, 8)

    // A rising gradient: dHash 0, far from [fallingGradient].
    private fun risingGradient() = Thumbnail(IntArray(9 * 8) { gray(60 + it % 9 * 20) }, 9, 8)

    private fun channel(bytes: ByteArray): FileChannel {
        val file = createTempFile().toFile().apply { writeBytes(bytes); deleteOnExit() }
        return FileInputStream(file).channel
    }

    private fun photo(
        id: Long,
        bytes: ByteArray,
        hours: Long? = null,
        width: Int = 4000,
        screenshot: Boolean = false,
    ) {
        files[id] = bytes
        library += MediaEntry(
            mediaId = id,
            kind = MediaKind.IMAGE,
            size = bytes.size.toLong(),
            width = width,
            height = 3000,
            dateTaken = hours?.let { it * HOUR },
            dateModified = 10,
            bucket = "Camera",
            relativePath = "DCIM/Camera/",
            isFavorite = false,
            isScreenshot = screenshot,
        )
    }

    private fun bytes(size: Int, seed: Int = 0) = ByteArray(size) { (it * 31 + seed).toByte() }

    private fun run() = scan.run(CancellationSignal()) { _, _, _ -> }

    @Test
    fun `similar photos with no date or days apart form a similar group, never a burst`() {
        photo(1, bytes(1000))
        photo(2, bytes(1001), hours = 0)
        photo(3, bytes(1002), hours = 72)

        val group = run().groups.single()

        assertEquals(GroupType.SIMILAR, group.type)
        assertEquals(listOf(1L, 2L, 3L), group.memberIds)
        assertEquals(2001L, group.bytesReclaimable)
    }

    @Test
    fun `photos whose hashes differ stay apart`() {
        photo(1, bytes(1000))
        photo(2, bytes(1001))
        thumbnails[2] = risingGradient()

        assertEquals(emptyList<Any>(), run().groups)
    }

    @Test
    fun `an exact group with no similar photo stays exact`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        photo(3, bytes(2000))
        thumbnails[3] = risingGradient()

        val group = run().groups.single()

        assertEquals(GroupType.EXACT, group.type)
        assertEquals(listOf(1L, 2L), group.memberIds)
    }

    @Test
    fun `an exact group whose photo is in a similar group joins it, no photo in two groups`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        photo(3, bytes(3000))
        thumbnails[1] = sharpGradient()

        val group = run().groups.single()

        assertEquals(GroupType.SIMILAR, group.type)
        assertEquals(listOf(1L, 2L, 3L), group.memberIds)
        // The copy shares the sharpness of photo 1, so sharpness decides before size.
        assertEquals(1L, group.keepId)
        assertEquals(4000L, group.bytesReclaimable)
    }

    @Test
    fun `only the photos stage 2 can compare get a thumbnail, dated or not`() {
        photo(1, bytes(1000))
        photo(2, bytes(1001), hours = 5)
        photo(3, bytes(1002), screenshot = true)
        photo(4, bytes(1003), width = 0)
        photo(5, bytes(1000))

        run()

        assertEquals(setOf(1L, 2L), loaded.toSet())
    }

    @Test
    fun `progress runs through the five stages in order, each from zero to its total`() {
        photo(1, bytes(300_000))
        photo(2, bytes(300_000))
        photo(3, bytes(5000))
        val events = mutableListOf<Triple<ScanStage, Int, Int>>()

        scan.run(CancellationSignal()) { stage, done, total -> events += Triple(stage, done, total) }

        val expected = listOf(
            Triple(ScanStage.INDEXING, 0, 3),
            Triple(ScanStage.INDEXING, 1, 3),
            Triple(ScanStage.INDEXING, 2, 3),
            Triple(ScanStage.INDEXING, 3, 3),
            Triple(ScanStage.QUICK_HASH, 0, 2),
            Triple(ScanStage.QUICK_HASH, 1, 2),
            Triple(ScanStage.QUICK_HASH, 2, 2),
            Triple(ScanStage.FULL_HASH, 0, 2),
            Triple(ScanStage.FULL_HASH, 1, 2),
            Triple(ScanStage.FULL_HASH, 2, 2),
            Triple(ScanStage.ANALYZE, 0, 2),
            Triple(ScanStage.ANALYZE, 1, 2),
            Triple(ScanStage.ANALYZE, 2, 2),
            Triple(ScanStage.COMPARE, 0, 2),
            Triple(ScanStage.COMPARE, 1, 2),
            Triple(ScanStage.COMPARE, 2, 2),
        )
        assertEquals(expected, events)
    }

    @Test
    fun `a scan cancelled while comparing keeps the stored result`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        val first = run()
        photo(3, bytes(1001))
        photo(4, bytes(1002))
        val cancel = CancellationSignal()

        assertThrows(OperationCanceledException::class.java) {
            scan.run(cancel) { stage, _, _ -> if (stage == ScanStage.COMPARE) cancel.cancel() }
        }

        assertEquals(first, storedResult(db))
    }

    @Test
    fun `the result replaces every stored group`() {
        photo(1, bytes(1000))
        photo(2, bytes(1001))
        run()
        library.clear()
        db.mediaIndex().delete(listOf(1, 2))
        photo(3, bytes(1000))
        photo(4, bytes(1000))
        thumbnails[3] = risingGradient()

        val groups = run().groups

        assertEquals(listOf(listOf(3L, 4L)), groups.map { it.memberIds })
        assertEquals(GroupType.EXACT, groups.single().type)
    }
}
