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
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertThrows
import org.junit.Rule
import org.junit.Test
import org.junit.rules.TemporaryFolder
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config
import java.io.File
import java.io.FileInputStream
import java.io.IOException

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class ExactGroupFinderTest {
    @get:Rule
    val tmp = TemporaryFolder()

    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    private val files = mutableMapOf<Long, File>()
    private val opened = mutableListOf<Long>()
    private val opensBeforeError = mutableMapOf<Long, Int>()
    private val finder = ExactGroupFinder(db) { id ->
        if (opened.count { it == id } == opensBeforeError[id]) throw IOException("read error")
        opened += id
        FileInputStream(files.getValue(id)).channel
    }

    @After
    fun close() = db.close()

    private fun image(
        id: Long,
        bytes: ByteArray,
        width: Int = 4000,
        height: Int = 3000,
        kind: MediaKind = MediaKind.IMAGE,
        dateModified: Long = 10,
    ) {
        files[id] = File(tmp.root, "$id").apply { writeBytes(bytes) }
        db.mediaIndex().upsert(
            listOf(
                MediaEntry(
                    mediaId = id,
                    kind = kind,
                    size = bytes.size.toLong(),
                    width = width,
                    height = height,
                    dateTaken = null,
                    dateModified = dateModified,
                    bucket = "Camera",
                    relativePath = "DCIM/Camera/",
                    isFavorite = false,
                    isScreenshot = false,
                ),
            ),
        )
    }

    private fun bytes(size: Int, seed: Int = 0) = ByteArray(size) { (it * 31 + seed).toByte() }

    @Test
    fun `byte-identical photos form one exact group`() {
        image(1, bytes(1000))
        image(2, bytes(1000))

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = emptySet()), finder.find())
    }

    @Test
    fun `byte-identical large photos form one exact group`() {
        image(3, bytes(300_000))
        image(1, bytes(300_000))
        image(2, bytes(300_000, seed = 1))

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 3L)), skipped = emptySet()), finder.find())
    }

    @Test
    fun `same size but different content is no group`() {
        image(1, bytes(1000))
        image(2, bytes(1000, seed = 1))

        assertEquals(ExactGroups(groups = emptyList(), skipped = emptySet()), finder.find())
    }

    @Test
    fun `a difference between the first and last 64 KB is no group`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000).also { it[150_000] = (it[150_000] + 1).toByte() })

        assertEquals(ExactGroups(groups = emptyList(), skipped = emptySet()), finder.find())
    }

    @Test
    fun `different dimensions or a video are not candidates`() {
        image(1, bytes(1000))
        image(2, bytes(1000), width = 3000, height = 4000)
        image(3, bytes(1000), kind = MediaKind.VIDEO)

        assertEquals(ExactGroups(groups = emptyList(), skipped = emptySet()), finder.find())
        assertEquals(emptyList<Long>(), opened)
    }

    @Test
    fun `an unreadable photo is skipped and never grouped`() {
        image(1, bytes(1000))
        image(2, bytes(1000))
        image(3, bytes(1000))
        files.getValue(3).delete()

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = setOf(3L)), finder.find())
    }

    @Test
    fun `a photo that fails the confirm read is skipped and leaves no cache row`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000))
        image(3, bytes(300_000))
        opensBeforeError[3] = 1

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = setOf(3L)), finder.find())
        assertEquals(listOf(1L, 2L), db.hashCache().valid(HASH_VERSION).map { it.mediaId }.sorted())
    }

    @Test
    fun `a quick hash written in an earlier batch stays when the confirm read fails`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000))
        image(3, bytes(300_000))
        (4L..201L).forEach { image(it, bytes(1000, seed = it.toInt())) }
        opensBeforeError[3] = 1

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = setOf(3L)), finder.find())
        val row = db.hashCache().valid(HASH_VERSION).single { it.mediaId == 3L }
        assertNotNull(row.sha1Quick)
        assertEquals(null, row.sha1Full)
    }

    @Test
    fun `a photo whose size changed since indexing is skipped`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000))
        files.getValue(2).appendBytes(bytes(10))

        assertEquals(ExactGroups(groups = emptyList(), skipped = setOf(2L)), finder.find())
    }

    @Test
    fun `valid cached hashes are not read again`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000))
        finder.find()
        opened.clear()

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = emptySet()), finder.find())
        assertEquals(emptyList<Long>(), opened)
    }

    @Test
    fun `a changed photo is hashed again`() {
        image(1, bytes(1000))
        image(2, bytes(1000))
        finder.find()
        image(2, bytes(1000, seed = 1), dateModified = 11)
        opened.clear()

        assertEquals(ExactGroups(groups = emptyList(), skipped = emptySet()), finder.find())
        assertEquals(listOf(2L), opened)
    }

    @Test
    fun `stage 1 keeps the stage 2 hashes of a valid row`() {
        image(1, bytes(1000))
        image(2, bytes(1000))
        val stage2 = HashEntry(1, null, null, dhash = 42, sharpness = 1.5, brightness = 90.0, dateModified = 10, size = 1000, HASH_VERSION, 0)
        db.hashCache().upsert(listOf(stage2))

        finder.find()

        val row = db.hashCache().valid(HASH_VERSION).single { it.mediaId == 1L }
        assertEquals(42L, row.dhash)
        assertEquals(1.5, row.sharpness!!, 0.0)
        assertNotNull(row.sha1Full)
    }

    @Test
    fun `a stale row is replaced by one for the indexed file`() {
        image(1, bytes(1000), dateModified = 11)
        image(2, bytes(1000))
        val stale = HashEntry(1, "old", "old", dhash = 42, sharpness = 1.5, brightness = 90.0, dateModified = 10, size = 1000, HASH_VERSION, 0)
        db.hashCache().upsert(listOf(stale))

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = emptySet()), finder.find())

        val row = db.hashCache().valid(HASH_VERSION).single { it.mediaId == 1L }
        assertEquals(11L, row.dateModified)
        assertEquals(null, row.dhash)
        assertEquals(null, row.sharpness)
    }

    @Test
    fun `hashes read before a cancel are kept`() {
        image(1, bytes(1000))
        image(2, bytes(1000))
        val cancel = CancellationSignal()

        assertThrows(OperationCanceledException::class.java) {
            finder.find(cancel, onQuickHash = { done, _ -> if (done == 1) cancel.cancel() })
        }
        opened.clear()

        assertEquals(ExactGroups(groups = listOf(listOf(1L, 2L)), skipped = emptySet()), finder.find())
        assertEquals(listOf(2L), opened)
    }

    @Test
    fun `hashes are written in batches of 200 as progress goes`() {
        (1L..450L).forEach { image(it, bytes(1000, seed = it.toInt())) }
        val rowsAt = mutableMapOf<Int, Int>()

        finder.find(onQuickHash = { done, _ -> if (done in setOf(0, 199, 200, 450)) rowsAt[done] = db.hashCache().valid(HASH_VERSION).size })

        assertEquals(mapOf(0 to 0, 199 to 0, 200 to 200, 450 to 400), rowsAt)
        assertEquals(450, db.hashCache().valid(HASH_VERSION).size)
    }

    @Test
    fun `progress counts the quick hashes, then the full hashes to read`() {
        image(1, bytes(300_000))
        image(2, bytes(300_000))
        image(3, bytes(300_000, seed = 1))
        image(4, bytes(2000))
        val quick = mutableListOf<Pair<Int, Int>>()
        val full = mutableListOf<Pair<Int, Int>>()

        finder.find(onQuickHash = { done, total -> quick += done to total }, onFullHash = { done, total -> full += done to total })

        assertEquals(listOf(0 to 3, 1 to 3, 2 to 3, 3 to 3), quick)
        assertEquals(listOf(0 to 2, 1 to 2, 2 to 2), full)
    }

    @Test
    fun `nothing to read still reports each step as done`() {
        val quick = mutableListOf<Pair<Int, Int>>()
        val full = mutableListOf<Pair<Int, Int>>()

        finder.find(onQuickHash = { done, total -> quick += done to total }, onFullHash = { done, total -> full += done to total })

        assertEquals(listOf(0 to 0), quick)
        assertEquals(listOf(0 to 0), full)
    }
}
