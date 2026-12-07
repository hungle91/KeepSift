package com.xocami.keepsift.core.scan

import android.os.CancellationSignal
import android.os.OperationCanceledException
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.DupGroup
import com.xocami.keepsift.core.GroupType
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.duplicate.ExactGroupFinder
import com.xocami.keepsift.core.duplicate.Thumbnail
import com.xocami.keepsift.core.duplicate.ThumbnailHasher
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertThrows
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.FileInputStream
import java.io.FileNotFoundException
import java.io.IOException
import java.nio.channels.FileChannel
import kotlin.io.path.createTempFile

private const val MINUTE = 60_000L

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class StandardScanTest {
    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    /** What MediaStore shows; the fake refresh writes it to `media_index`. */
    private val library = mutableListOf<MediaEntry>()
    private val files = mutableMapOf<Long, ByteArray>()
    private val thumbnails = mutableMapOf<Long, Thumbnail>()
    private val loaded = mutableListOf<Long>()
    private val opened = mutableListOf<Long>()
    private val badThumbnails = mutableSetOf<Long>()
    private var indexSkipped = mapOf<MediaKind, Int>()

    private val scan = StandardScan(
        db = db,
        refreshIndex = { _, onProgress ->
            onProgress(0, library.size)
            db.mediaIndex().upsert(library)
            library.indices.forEach { onProgress(it + 1, library.size) }
            indexSkipped
        },
        exact = ExactGroupFinder(db) { id ->
            opened += id
            channel(files[id] ?: throw FileNotFoundException("$id"))
        },
        hasher = ThumbnailHasher(db) { id, _ ->
            synchronized(loaded) { loaded += id }
            if (id in badThumbnails) throw IOException("no thumbnail")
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

    private fun channel(bytes: ByteArray): FileChannel {
        val file = createTempFile().toFile().apply { writeBytes(bytes); deleteOnExit() }
        return FileInputStream(file).channel
    }

    private fun photo(
        id: Long,
        bytes: ByteArray,
        minutes: Long? = null,
        path: String = "DCIM/Camera/",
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
            dateTaken = minutes?.let { it * MINUTE },
            dateModified = 10,
            bucket = path.removeSuffix("/").substringAfterLast('/'),
            relativePath = path,
            isFavorite = false,
            isScreenshot = screenshot,
        )
    }

    private fun bytes(size: Int, seed: Int = 0) = ByteArray(size) { (it * 31 + seed).toByte() }

    private fun run() = scan.run(CancellationSignal()) { _, _, _ -> }

    private fun ScanResult.withoutIds() = copy(groups = groups.map { it.copy(groupId = 0) })

    @Test
    fun `byte-identical copies form an exact group that keeps the earliest`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        photo(3, bytes(2000))

        val expected = ScanResult(
            groups = listOf(
                DupGroup(
                    groupId = 0,
                    type = GroupType.EXACT,
                    memberIds = listOf(1, 2),
                    keepId = 1,
                    reasonCode = "earliest",
                    reasonParams = mapOf("count" to "2", "size" to "1000"),
                    bytesReclaimable = 1000,
                ),
            ),
            bytesReclaimable = 1000,
            scannedCount = 3,
            skippedCount = 0,
        )
        assertEquals(expected, run().withoutIds())
    }

    @Test
    fun `similar photos taken minutes apart form a burst group`() {
        photo(1, bytes(1000), minutes = 0)
        photo(2, bytes(1001), minutes = 2)

        val expected = DupGroup(
            groupId = 0,
            type = GroupType.BURST,
            memberIds = listOf(1, 2),
            keepId = 2,
            reasonCode = "largest",
            reasonParams = mapOf("count" to "2", "size" to "1001", "seconds" to "120"),
            bytesReclaimable = 1000,
        )
        assertEquals(listOf(expected), run().withoutIds().groups)
    }

    @Test
    fun `an exact group whose photo is in a burst joins the burst group`() {
        photo(1, bytes(1000), minutes = 0)
        photo(2, bytes(1000), minutes = 0)
        photo(3, bytes(3000), minutes = 1)
        thumbnails[1] = sharpGradient()

        val group = run().groups.single()

        assertEquals(GroupType.BURST, group.type)
        assertEquals(listOf(1L, 2L, 3L), group.memberIds)
        // The copy shares the sharpness of photo 1, so sharpness decides before size.
        assertEquals(1L, group.keepId)
        assertEquals("sharpest", group.reasonCode)
        assertEquals(4000L, group.bytesReclaimable)
    }

    @Test
    fun `only photos that could join a burst get a thumbnail`() {
        photo(1, bytes(1000), minutes = 0)
        photo(2, bytes(1001), minutes = 30)
        photo(3, bytes(1002), minutes = 100)
        photo(4, bytes(1003), minutes = 101, screenshot = true)
        photo(5, bytes(1004))
        photo(6, bytes(1005), minutes = 1, width = 0)
        photo(7, bytes(1000), minutes = 0)

        run()

        assertEquals(setOf(1L, 2L), loaded.toSet())
    }

    @Test
    fun `items skipped at any stage are counted once and never grouped`() {
        indexSkipped = mapOf(MediaKind.IMAGE to 1)
        photo(1, bytes(1000), minutes = 0)
        photo(2, bytes(1000), minutes = 1)
        files.remove(2)
        photo(3, bytes(1003), minutes = 2)
        badThumbnails += 3

        val result = run()

        assertEquals(3L, result.skippedCount)
        assertEquals(emptyList<DupGroup>(), result.groups)
        assertFalse(2L in loaded)
    }

    @Test
    fun `rows skipped while indexing count only when they are photos`() {
        indexSkipped = mapOf(MediaKind.IMAGE to 1, MediaKind.VIDEO to 2)

        val result = run()

        assertEquals(1L, result.skippedCount)
    }

    @Test
    fun `progress runs through the four stages in order, each from zero to its total`() {
        photo(1, bytes(300_000), minutes = 0)
        photo(2, bytes(300_000), minutes = 0)
        photo(3, bytes(5000), minutes = 1)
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
            Triple(ScanStage.BURST, 0, 2),
            Triple(ScanStage.BURST, 1, 2),
            Triple(ScanStage.BURST, 2, 2),
        )
        assertEquals(expected, events)
    }

    @Test
    fun `groups are sorted by reclaimable bytes, largest first, then by first id`() {
        photo(5, bytes(3000))
        photo(6, bytes(3000))
        photo(3, bytes(1000, seed = 1))
        photo(4, bytes(1000, seed = 1))
        photo(1, bytes(1000))
        photo(2, bytes(1000))

        val groups = run().groups

        assertEquals(listOf(listOf(5L, 6L), listOf(1L, 2L), listOf(3L, 4L)), groups.map { it.memberIds })
    }

    @Test
    fun `a cancelled scan keeps the stored result, and the next scan runs whole`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        val first = run()
        photo(3, bytes(1000))
        photo(4, bytes(2000), minutes = 0)
        photo(5, bytes(2001), minutes = 1)
        val cancel = CancellationSignal()

        assertThrows(OperationCanceledException::class.java) {
            scan.run(cancel) { stage, _, _ -> if (stage == ScanStage.BURST) cancel.cancel() }
        }

        assertEquals(first, storedResult(db))
        assertEquals(listOf(listOf(1L, 2L, 3L), listOf(4L, 5L)), run().groups.map { it.memberIds })
    }

    @Test
    fun `a scan killed in stage 1 resumes after its written batches and finds the same groups`() {
        (1L..450L).forEach { photo(it, bytes(1000, seed = (it / 2).toInt())) }
        var persisted = emptyList<HashEntry>()

        assertThrows(IllegalStateException::class.java) {
            scan.run(CancellationSignal()) { stage, done, _ ->
                if (stage == ScanStage.QUICK_HASH && done == 300) {
                    persisted = db.hashCache().valid(HASH_VERSION)
                    throw IllegalStateException("process killed")
                }
            }
        }
        // A killed process writes nothing more: no finally block runs.
        db.hashCache().delete(library.map { it.mediaId })
        db.hashCache().upsert(persisted)
        opened.clear()

        val resumed = run()

        assertEquals(200, persisted.size)
        assertEquals(250, opened.size)
        db.hashCache().delete(library.map { it.mediaId })
        assertEquals(run().withoutIds(), resumed.withoutIds())
    }

    @Test
    fun `a group with a member gone from the index is left out when read`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))
        photo(3, bytes(2000))
        photo(4, bytes(2000))
        run()

        db.mediaIndex().delete(listOf(4))

        val stored = storedResult(db)!!
        assertEquals(listOf(listOf(1L, 2L)), stored.groups.map { it.memberIds })
        assertEquals(1000L, stored.bytesReclaimable)
    }

    @Test
    fun `photos that leave the index during stage 1 leave their groups, and the scan ends with a result`() {
        photo(1, bytes(1000), minutes = 0)
        photo(2, bytes(1000), minutes = 0)
        photo(3, bytes(1000), minutes = 0)
        photo(4, bytes(2000))
        photo(5, bytes(2000))
        val scan = StandardScan(
            db = db,
            refreshIndex = { _, _ -> db.mediaIndex().upsert(library); emptyMap() },
            exact = ExactGroupFinder(db) { id ->
                // As a delete from the trash would, while stage 1 reads the files.
                if (id == 5L) db.mediaIndex().delete(listOf(1L, 5L))
                channel(files.getValue(id))
            },
            hasher = ThumbnailHasher(db) { _, _ -> fallingGradient() },
            now = { 1 },
        )

        val result = scan.run(CancellationSignal()) { _, _, _ -> }

        assertEquals(listOf(listOf(2L, 3L)), result.groups.map { it.memberIds })
        assertEquals(GroupType.EXACT, result.groups.single().type)
        assertEquals(1000L, result.bytesReclaimable)
    }

    @Test
    fun `no result is stored before the first scan`() {
        assertNull(storedResult(db))
    }

    @Test
    fun `the result is stored and read back the same`() {
        photo(1, bytes(1000))
        photo(2, bytes(1000))

        val result = run()

        assertEquals(result, storedResult(db))
    }
}
