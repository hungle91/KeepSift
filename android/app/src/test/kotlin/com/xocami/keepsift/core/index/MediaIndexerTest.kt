package com.xocami.keepsift.core.index

import android.Manifest
import android.app.Application
import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri
import android.os.CancellationSignal
import android.os.OperationCanceledException
import android.provider.BaseColumns
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.db.HashEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.After
import org.junit.Before
import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class MediaIndexerTest {
    private val columns = arrayOf(
        BaseColumns._ID,
        MediaColumns.SIZE,
        MediaColumns.WIDTH,
        MediaColumns.HEIGHT,
        MediaColumns.DATE_TAKEN,
        MediaColumns.DATE_MODIFIED,
        MediaColumns.BUCKET_DISPLAY_NAME,
        MediaColumns.RELATIVE_PATH,
        MediaColumns.DISPLAY_NAME,
        MediaColumns.IS_FAVORITE,
    )

    private fun cursor(vararg rows: Array<Any?>) = MatrixCursor(columns).apply { rows.forEach(::addRow) }

    private fun row(
        id: Long,
        size: Long? = 100,
        width: Int? = 4000,
        height: Int? = 3000,
        dateTaken: Long? = 1_700_000_000_000,
        dateModified: Long? = 1_700_000_000,
        path: String? = "DCIM/Camera/",
        name: String? = "IMG_$id.jpg",
        favorite: Int = 0,
    ): Array<Any?> = arrayOf(id, size, width, height, dateTaken, dateModified, "Camera", path, name, favorite)

    @Before
    fun reset() {
        FakeMediaStore.denied = false
        FakeMediaStore.images = cursor()
        FakeMediaStore.videos = cursor()
        FakeMediaStore.audio = cursor()
        FakeMediaStore.queried.clear()
        shadowOf(ApplicationProvider.getApplicationContext<Application>())
            .grantPermissions(Manifest.permission.READ_MEDIA_IMAGES, Manifest.permission.READ_MEDIA_VIDEO)
    }

    private fun entry(id: Long) = MediaEntry(
        mediaId = id,
        kind = MediaKind.IMAGE,
        size = 100,
        width = 4000,
        height = 3000,
        dateTaken = 1_700_000_000_000,
        dateModified = 1_700_000_000,
        bucket = "Camera",
        relativePath = "DCIM/Camera/",
        isFavorite = false,
        isScreenshot = false,
    )

    @Test
    fun readsAllColumns() {
        val rows = readEntries(cursor(row(1, favorite = 1)), MediaKind.IMAGE)
        assertEquals(listOf(entry(1).copy(isFavorite = true)), rows)
    }

    @Test
    fun unusableRowsAreNull() {
        val rows = readEntries(
            cursor(row(1, size = null), row(2, size = 0), row(3, dateModified = null), row(4)),
            MediaKind.IMAGE,
        )
        assertEquals(listOf(null, null, null, entry(4)), rows)
    }

    @Test
    fun missingDimensionsAndDateTakenAreKept() {
        val rows = readEntries(cursor(row(1, width = null, height = null, dateTaken = null)), MediaKind.VIDEO)
        assertEquals(
            listOf(entry(1).copy(kind = MediaKind.VIDEO, width = 0, height = 0, dateTaken = null)),
            rows,
        )
    }

    @Test
    fun screenshotFromDisplayName() {
        val rows = readEntries(cursor(row(1, name = "Screenshot_20260101.png")), MediaKind.IMAGE)
        assertEquals(true, rows.single()!!.isScreenshot)
    }

    @Test
    fun reportsEachRow() {
        var count = 0
        readEntries(cursor(row(1), row(2, size = null)), MediaKind.IMAGE) { count++ }
        assertEquals(2, count)
    }

    private val db = Room.inMemoryDatabaseBuilder(
        ApplicationProvider.getApplicationContext(),
        KeepSiftDatabase::class.java,
    ).allowMainThreadQueries().build()

    @After
    fun close() = db.close()

    private fun hash(id: Long) = HashEntry(id, "quick$id", null, 1L, 1.0, 90.0, 1_700_000_000, 100, 1, 20)

    @Test
    fun writeRemovesMissingRowsAndTheirHashes() {
        db.mediaIndex().upsert(listOf(entry(1), entry(2), entry(3)))
        db.hashCache().upsert(listOf(hash(1), hash(2)))

        writeIndex(db, setOf(MediaKind.IMAGE), listOf(entry(1), entry(3).copy(isFavorite = true), entry(4)))

        assertEquals(
            setOf(entry(1), entry(3).copy(isFavorite = true), entry(4)),
            db.mediaIndex().all().toSet(),
        )
        // valid() would hide hash 2 through its join, so read the table itself.
        db.query("SELECT media_id FROM hash_cache", null).use {
            assertEquals(listOf(1L), generateSequence { if (it.moveToNext()) it.getLong(0) else null }.toList())
        }
    }

    @Test
    fun writeLeavesOtherKindsAlone() {
        val audio = entry(9).copy(kind = MediaKind.AUDIO)
        db.mediaIndex().upsert(listOf(entry(1), audio))

        writeIndex(db, setOf(MediaKind.IMAGE, MediaKind.VIDEO), emptyList())

        assertEquals(listOf(audio), db.mediaIndex().all())
    }

    class FakeMediaStore : ContentProvider() {
        override fun onCreate() = true

        override fun query(uri: Uri, p: Array<String>?, s: String?, a: Array<String>?, o: String?): Cursor? {
            assertEquals(MediaStore.VOLUME_EXTERNAL_PRIMARY, uri.pathSegments.first())
            queried += uri.pathSegments[1]
            return when {
                denied -> throw SecurityException("permission revoked")
                uri.pathSegments[1] == "audio" -> audio
                uri.pathSegments[1] == "images" -> images
                else -> videos
            }
        }

        override fun getType(uri: Uri) = null
        override fun insert(uri: Uri, values: ContentValues?) = null
        override fun delete(uri: Uri, s: String?, a: Array<String>?) = 0
        override fun update(uri: Uri, v: ContentValues?, s: String?, a: Array<String>?) = 0

        companion object {
            var denied = false
            var images: Cursor? = null
            var videos: Cursor? = null
            var audio: Cursor? = null
            val queried = mutableListOf<String>()
        }
    }

    private fun indexer(): MediaIndexer {
        Robolectric.setupContentProvider(FakeMediaStore::class.java, MediaStore.AUTHORITY)
        return MediaIndexer(ApplicationProvider.getApplicationContext(), db)
    }

    @Test
    fun refreshIndexesImagesAndVideosAndCountsSkipped() {
        FakeMediaStore.images = cursor(row(1), row(2, size = null))
        FakeMediaStore.videos = cursor(row(3), row(4, size = 0))
        db.mediaIndex().upsert(listOf(entry(2), entry(5)))
        val progress = mutableListOf<Pair<Int, Int>>()

        val skipped = indexer().refresh { done, total -> progress += done to total }

        assertEquals(mapOf(MediaKind.IMAGE to 1, MediaKind.VIDEO to 1), skipped)
        assertEquals(setOf(entry(1), entry(3).copy(kind = MediaKind.VIDEO)), db.mediaIndex().all().toSet())
        assertEquals(listOf(0 to 4, 1 to 4, 2 to 4, 3 to 4, 4 to 4), progress)
    }

    @Test
    fun failedQueryChangesNothing() {
        FakeMediaStore.denied = true
        db.mediaIndex().upsert(listOf(entry(1)))

        assertThrows(SecurityException::class.java) { indexer().refresh() }
        assertEquals(listOf(entry(1)), db.mediaIndex().all())
    }

    @Test
    fun withoutPermissionChangesNothing() {
        // MediaStore then returns only this app's own files, an empty list, instead of throwing.
        shadowOf(ApplicationProvider.getApplicationContext<Application>())
            .denyPermissions(Manifest.permission.READ_MEDIA_IMAGES, Manifest.permission.READ_MEDIA_VIDEO)
        db.mediaIndex().upsert(listOf(entry(1)))

        assertThrows(SecurityException::class.java) { indexer().refresh() }
        assertEquals(listOf(entry(1)), db.mediaIndex().all())
    }

    @Test
    fun partialAccessIndexesTheSelectedItems() {
        shadowOf(ApplicationProvider.getApplicationContext<Application>()).apply {
            denyPermissions(Manifest.permission.READ_MEDIA_IMAGES, Manifest.permission.READ_MEDIA_VIDEO)
            grantPermissions(Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED)
        }
        FakeMediaStore.images = cursor(row(2))
        db.mediaIndex().upsert(listOf(entry(1)))

        indexer().refresh()

        assertEquals(listOf(entry(2)), db.mediaIndex().all())
    }

    private fun audio(id: Long) =
        entry(id).copy(kind = MediaKind.AUDIO, width = 0, height = 0, dateTaken = null)

    private fun audioRow(id: Long, size: Long? = 100, name: String = "track$id.mp3") =
        row(id, size = size, width = null, height = null, dateTaken = null, name = name)

    private fun grantAudio() = shadowOf(ApplicationProvider.getApplicationContext<Application>())
        .grantPermissions(Manifest.permission.READ_MEDIA_AUDIO)

    @Test
    fun refreshNeverQueriesAudio() {
        grantAudio()
        db.mediaIndex().upsert(listOf(audio(9)))

        indexer().refresh()

        assertEquals(listOf("images", "video"), FakeMediaStore.queried)
        assertEquals(listOf(audio(9)), db.mediaIndex().all())
    }

    @Test
    fun withoutAudioPermissionAudioIsNotQueriedAndPhotosStillIndex() {
        FakeMediaStore.images = cursor(row(1))
        val indexer = indexer()

        assertThrows(SecurityException::class.java) { indexer.refreshAudio() }
        assertEquals(emptyList<String>(), FakeMediaStore.queried)

        assertEquals(mapOf(MediaKind.IMAGE to 0, MediaKind.VIDEO to 0), indexer.refresh())
        assertEquals(listOf(entry(1)), db.mediaIndex().all())
    }

    @Test
    fun refreshAudioReplacesOnlyAudioRows() {
        grantAudio()
        // A track named like a screenshot must not become a target of the screenshot rules.
        FakeMediaStore.audio = cursor(audioRow(2, name = "Screenshot sound.mp3"), audioRow(3, size = 0))
        db.mediaIndex().upsert(listOf(entry(1), audio(9)))

        val skipped = indexer().refreshAudio()

        assertEquals(1, skipped)
        assertEquals(listOf("audio"), FakeMediaStore.queried)
        assertEquals(setOf(entry(1), audio(2)), db.mediaIndex().all().toSet())
    }

    @Test
    @Config(sdk = [30])
    fun beforeAndroid13StorageAccessCoversAudio() {
        shadowOf(ApplicationProvider.getApplicationContext<Application>())
            .grantPermissions(Manifest.permission.READ_EXTERNAL_STORAGE)
        FakeMediaStore.audio = cursor(audioRow(2))

        indexer().refreshAudio()

        assertEquals(listOf(audio(2)), db.mediaIndex().all())
    }

    @Test
    fun cancelledRefreshChangesNothing() {
        FakeMediaStore.images = cursor(row(2))
        db.mediaIndex().upsert(listOf(entry(1)))
        val cancel = CancellationSignal().apply { cancel() }

        assertThrows(OperationCanceledException::class.java) { indexer().refresh(cancel) }
        assertEquals(listOf(entry(1)), db.mediaIndex().all())
    }
}
