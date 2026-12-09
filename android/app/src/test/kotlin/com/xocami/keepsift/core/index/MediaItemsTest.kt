package com.xocami.keepsift.core.index

import android.provider.MediaStore.Files.FileColumns
import androidx.room.Room
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.CategoryKind
import com.xocami.keepsift.core.db.CompressedEntry
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class MediaItemsTest {
    private val context = ApplicationProvider.getApplicationContext<android.content.Context>()
    private val db = Room.inMemoryDatabaseBuilder(context, KeepSiftDatabase::class.java).allowMainThreadQueries().build()
    private val media = MediaItems(db, context.contentResolver)

    @After
    fun close() = db.close()

    private fun entry(id: Long, dateTaken: Long? = 5_000, bucket: String? = "Camera") = MediaEntry(
        mediaId = id,
        kind = MediaKind.IMAGE,
        size = 100 + id,
        width = 4000,
        height = 3000,
        dateTaken = dateTaken,
        dateModified = 7,
        bucket = bucket,
        relativePath = "DCIM/Camera/",
        isFavorite = false,
        isScreenshot = false,
    )

    @Test
    fun returnsTheRequestedIndexedPhotos() {
        db.mediaIndex().upsert(listOf(entry(1), entry(2), entry(3)))

        val items = media.items(listOf(1, 3, 99)).sortedBy { it.id }

        assertEquals(listOf(1L, 3L), items.map { it.id })
        assertEquals(101L, items[0].sizeBytes)
        assertEquals("Camera", items[0].folder)
        assertEquals(4000L, items[0].width)
        assertEquals(3000L, items[0].height)
        assertEquals("content://media/external_primary/images/media/1", items[0].uri)
    }

    @Test
    fun takesTheModifiedTimeInMillisWhenNoTakenTime() {
        db.mediaIndex().upsert(listOf(entry(1, dateTaken = null), entry(2)))

        val byId = media.items(listOf(1, 2)).associateBy { it.id }

        assertEquals(7_000L, byId.getValue(1).dateMillis)
        assertEquals(5_000L, byId.getValue(2).dateMillis)
    }

    @Test
    fun missingFolderStaysNull() {
        db.mediaIndex().upsert(listOf(entry(1, bucket = null)))

        assertNull(media.items(listOf(1)).single().folder)
    }

    @Test
    fun readsMoreIdsThanOneStatementBinds() {
        db.mediaIndex().upsert((1L..1500L).map { entry(it) })

        assertEquals(1500, media.items((1L..1500L).toList()).size)
    }

    @Test
    fun eachCleanableMediaTypeMapsToItsKind() {
        assertEquals(CategoryKind.IMAGE, kindOfMediaType(FileColumns.MEDIA_TYPE_IMAGE))
        assertEquals(CategoryKind.VIDEO, kindOfMediaType(FileColumns.MEDIA_TYPE_VIDEO))
        assertEquals(CategoryKind.AUDIO, kindOfMediaType(FileColumns.MEDIA_TYPE_AUDIO))
    }

    @Test(expected = IllegalArgumentException::class)
    fun aTypeOutsideTheCleanableOnesIsABug() {
        kindOfMediaType(FileColumns.MEDIA_TYPE_NONE)
    }

    @Test
    fun listsCompressedPhotosNewestFirstAndSkipsEditedOnes() {
        db.mediaIndex().upsert(listOf(entry(1), entry(2), entry(3), entry(4)))
        // entry(n) has size 100 + n and date_modified 7; 4 was edited after it was marked.
        db.compressed().upsert(
            listOf(
                CompressedEntry(1, 2, 101, 7, 0),
                CompressedEntry(2, 1, 102, 7, 0),
                CompressedEntry(3, 4, 103, 7, 0),
                CompressedEntry(4, 3, 99, 7, 0),
            ),
        )

        assertEquals(listOf(3L, 2L, 1L), media.compressedItems(null, 10).map { it.id })
        assertEquals(listOf(2L), media.compressedItems(3, 1).map { it.id })
    }
}
