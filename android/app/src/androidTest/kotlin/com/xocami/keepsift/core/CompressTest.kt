package com.xocami.keepsift.core

import android.content.ContentResolver
import android.content.ContentUris
import android.content.ContentValues
import android.graphics.ColorSpace
import android.graphics.ImageDecoder
import android.media.ExifInterface
import android.os.Bundle
import android.os.CancellationSignal
import android.os.StatFs
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import android.util.Size
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.xocami.keepsift.core.TestMedia.appPhoto
import com.xocami.keepsift.core.TestMedia.noisyJpeg
import com.xocami.keepsift.core.compress.COPY_FOLDER
import com.xocami.keepsift.core.compress.CompressEngine
import com.xocami.keepsift.core.index.uriOf
import java.security.MessageDigest
import org.junit.After
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Assume.assumeTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

/** `CompressEngine` on the real MediaStore and codecs (§5.5, #92). */
@RunWith(AndroidJUnit4::class)
class CompressTest {
    private val resolver: ContentResolver = TestMedia.context.contentResolver
    private var free: () -> Long = { Long.MAX_VALUE }
    private val engine = CompressEngine(TestMedia.context, freeBytes = { free() })

    @Before
    fun setUp() {
        TestMedia.requireAccess(MediaPermission.GRANTED)
        TestMedia.clear()
    }

    @After
    fun tearDown() {
        removeCopies(resolver)
        TestMedia.clear()
    }

    @Test
    fun eachLevelWritesASmallerCopyOfItsSizeInKeepSiftAndLeavesTheOriginalUntouched() {
        val original = appPhoto("level.jpg", noisyJpeg(4000, 3000))
        val digest = sha1(original)
        val expected = mapOf(
            CompressLevel.SAFE to Size(4000, 3000),
            CompressLevel.BALANCED to Size(3072, 2304),
            CompressLevel.MAX to Size(2048, 1536),
        )

        for ((level, size) in expected) {
            val end = engine.run(listOf(original), level, CancellationSignal()) { _, _ -> }

            assertEquals(level.name, CompressStop.COMPLETED, end.stop)
            val pair = end.pairs.single()
            assertEquals(original, pair.originalId)
            assertTrue(level.name, pair.copySize * 10 <= pair.originalSize * 9)
            assertEquals(level.name, size, shownSize(pair.copyId))
            val row = row(pair.copyId)
            assertEquals(COPY_FOLDER, row.getString(MediaColumns.RELATIVE_PATH))
            assertTrue(row.getString(MediaColumns.DISPLAY_NAME)!!.startsWith("level_ks"))
        }
        assertEquals(digest, sha1(original))
        assertEquals(Size(4000, 3000), shownSize(original))
    }

    @Test
    fun theCopyKeepsTheDatesAndCameraAndShowsTheSameWayUp() {
        val exif = mapOf(
            ExifInterface.TAG_DATETIME_ORIGINAL to "2024:05:01 10:00:00",
            ExifInterface.TAG_OFFSET_TIME_ORIGINAL to "+00:00",
            ExifInterface.TAG_MAKE to "KeepSift",
            ExifInterface.TAG_MODEL to "Test camera",
            ExifInterface.TAG_ORIENTATION to ExifInterface.ORIENTATION_ROTATE_90.toString(),
        )
        val original = appPhoto("rotated.jpg", noisyJpeg(4000, 3000, exif = exif))

        val pair = engine.run(listOf(original), CompressLevel.MAX, CancellationSignal()) { _, _ -> }.pairs.single()

        assertEquals(Size(3000, 4000), shownSize(original))
        assertEquals(Size(1536, 2048), shownSize(pair.copyId))
        val copy = exifOf(pair.copyId)
        assertEquals(ExifInterface.ORIENTATION_NORMAL, copy.getAttributeInt(ExifInterface.TAG_ORIENTATION, ExifInterface.ORIENTATION_NORMAL))
        for (tag in exif.keys - ExifInterface.TAG_ORIENTATION) assertEquals(tag, exif[tag], copy.getAttribute(tag))
        assertEquals(row(original).getLong(MediaColumns.DATE_TAKEN), row(pair.copyId).getLong(MediaColumns.DATE_TAKEN))
    }

    @Test
    fun theCopyKeepsAWideColorSpace() {
        val original = appPhoto("p3.jpg", noisyJpeg(1600, 1200, colorSpace = ColorSpace.get(ColorSpace.Named.DISPLAY_P3)))
        assertEquals(ColorSpace.get(ColorSpace.Named.DISPLAY_P3), colorSpace(original))

        val pair = engine.run(listOf(original), CompressLevel.SAFE, CancellationSignal()) { _, _ -> }.pairs.single()

        assertEquals(ColorSpace.get(ColorSpace.Named.DISPLAY_P3), colorSpace(pair.copyId))
    }

    @Test
    fun aCopyThatSavesTooLittleIsNotWrittenAndAGonePhotoIsUnreadable() {
        val small = appPhoto("small.jpg", noisyJpeg(1600, 1200, quality = 60))
        val gone = appPhoto("gone.jpg", noisyJpeg(800, 600, seed = 2))
        resolver.delete(uriOf(gone), null, null)

        val end = engine.run(listOf(small, gone), CompressLevel.SAFE, CancellationSignal()) { _, _ -> }

        assertEquals(CompressFinished(emptyList(), noGain = 1, unreadable = 1, stop = CompressStop.COMPLETED), end)
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = false))
    }

    @Test
    fun aCancelKeepsTheCopiesWrittenAndLeavesNothingPending() {
        val ids = (1..3).map { appPhoto("cancel_$it.jpg", noisyJpeg(1600, 1200, seed = it)) }
        val cancel = CancellationSignal()

        val end = engine.run(ids, CompressLevel.BALANCED, cancel) { done, _ -> if (done == 1) cancel.cancel() }

        assertEquals(CompressStop.CANCELLED, end.stop)
        assertEquals(listOf(ids.first()), end.pairs.map { it.originalId })
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = true))
    }

    @Test
    fun aCancelWhileACopyIsWrittenRemovesThatCopy() {
        val original = appPhoto("cancel_write.jpg", noisyJpeg(1600, 1200))
        val cancel = CancellationSignal()
        // The space check comes after the cancel check and before the write, so the cancel lands mid-photo.
        free = { cancel.cancel(); Long.MAX_VALUE }

        val end = engine.run(listOf(original), CompressLevel.MAX, cancel) { _, _ -> }

        assertEquals(CompressFinished(emptyList(), 0, 0, CompressStop.CANCELLED), end)
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = true))
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = false))
    }

    @Test
    fun aCopyLeftPendingByAnEarlierRunIsRemoved() {
        val leftover = checkNotNull(
            resolver.insert(
                MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY),
                ContentValues().apply {
                    put(MediaColumns.DISPLAY_NAME, "leftover_ks.jpg")
                    put(MediaColumns.MIME_TYPE, "image/jpeg")
                    put(MediaColumns.RELATIVE_PATH, COPY_FOLDER)
                    put(MediaColumns.IS_PENDING, 1)
                },
            ),
        )
        checkNotNull(resolver.openOutputStream(leftover)).use { it.write(ByteArray(1024)) }
        assertEquals(listOf(ContentUris.parseId(leftover)), copiesOf(resolver, TestMedia.context.packageName, pending = true))
        val original = appPhoto("after_leftover.jpg", noisyJpeg(1600, 1200))

        engine.run(listOf(original), CompressLevel.MAX, CancellationSignal()) { _, _ -> }

        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = true))
    }

    @Test
    fun runningOutOfSpaceStopsAndKeepsWhatWasWritten() {
        val ids = (1..2).map { appPhoto("space_$it.jpg", noisyJpeg(1600, 1200, seed = it)) }
        var checks = 0
        free = { if (checks++ == 0) Long.MAX_VALUE else 10L * 1024 * 1024 }

        val end = engine.run(ids, CompressLevel.MAX, CancellationSignal()) { _, _ -> }

        assertEquals(CompressStop.NO_SPACE, end.stop)
        assertEquals(listOf(ids.first()), end.pairs.map { it.originalId })
        assertEquals(end.pairs.map { it.copyId }, copiesOf(resolver, TestMedia.context.packageName, pending = false))
    }

    @Test
    fun aWriteThatRunsOutOfSpaceStopsWithNoSpaceAndLeavesNoCopy() {
        val original = appPhoto("enospc.jpg", noisyJpeg(1600, 1200))
        // The space check is told there is room, then the disk is filled so the write itself fails.
        val left = 256L * 1024
        val fill = StatFs(TestMedia.context.cacheDir.path).availableBytes - left
        TestMedia.shell("fallocate -l $fill $FILL")
        try {
            assumeTrue("the disk did not fill", StatFs(TestMedia.context.cacheDir.path).availableBytes < 1024 * 1024)

            val end = engine.run(listOf(original), CompressLevel.SAFE, CancellationSignal()) { _, _ -> }

            assertEquals(CompressFinished(emptyList(), 0, 0, CompressStop.NO_SPACE), end)
        } finally {
            TestMedia.shell("rm -f $FILL")
        }
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = true))
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = false))
    }

    @Test
    fun candidatesAreLargeJpegsOutsideKeepSiftThatAreNotMotionPhotos() {
        val large = appPhoto("large.jpg", noisyJpeg(1600, 1200))
        val small = appPhoto("tiny.jpg", noisyJpeg(320, 240, quality = 60))
        val png = appPhoto("shot.png", noisyJpeg(1600, 1200), mime = "image/png")
        val motion = appPhoto("motion.jpg", noisyJpeg(1600, 1200, seed = 3, exif = mapOf(ExifInterface.TAG_XMP to MOTION_XMP)))
        val copy = engine.run(listOf(large), CompressLevel.SAFE, CancellationSignal()) { _, _ -> }.pairs.single().copyId

        val listed = buildList {
            var page = engine.candidates(null, null, 100)
            while (true) {
                addAll(page.items.map { it.id })
                page = engine.candidates(page.afterSize ?: break, page.afterId, 100)
            }
        }

        assertTrue(large in listed)
        listOf(small, png, motion, copy).forEach { assertFalse("$it listed", it in listed) }
        assertEquals(listed.size, listed.toSet().size)
    }

    @Test
    fun theEstimateGivesTheSelectionSizeAndASmallerSizeAfter() {
        val ids = (1..2).map { appPhoto("estimate_$it.jpg", noisyJpeg(1600, 1200, seed = it)) }
        val before = ids.sumOf { row(it).getLong(MediaColumns.SIZE) }

        val estimate = engine.estimate(ids, CompressLevel.MAX)

        assertEquals(before, estimate.bytesBefore)
        assertTrue("${estimate.bytesAfter} of $before", estimate.bytesAfter in 1 until before * 9 / 10)
        assertEquals(emptyList<Long>(), copiesOf(resolver, TestMedia.context.packageName, pending = false))
    }

    @Test
    fun onlyOriginalsWhoseCopyIsStillThereAndUnchangedMayGoToTheTrash() {
        val ids = (1..3).map { appPhoto("pair_$it.jpg", noisyJpeg(1600, 1200, seed = it)) }
        val pairs = engine.run(ids, CompressLevel.MAX, CancellationSignal()) { _, _ -> }.pairs
        assertEquals(ids, pairs.map { it.originalId })
        assertEquals(ids, engine.originalsStillPaired(pairs))

        resolver.delete(uriOf(pairs[0].copyId), null, null)
        val trashed = pairs[1].copyId
        resolver.update(uriOf(trashed), ContentValues().apply { put(MediaColumns.IS_TRASHED, 1) }, null, null)
        try {
            assertEquals(listOf(ids[2]), engine.originalsStillPaired(pairs))
        } finally {
            resolver.delete(uriOf(trashed), Bundle().apply { putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE) })
        }
    }

    private fun sha1(id: Long): String = checkNotNull(resolver.openInputStream(uriOf(id))).use {
        MessageDigest.getInstance("SHA-1").digest(it.readBytes()).joinToString("") { b -> "%02x".format(b) }
    }

    /** As a viewer shows it, orientation applied. */
    private fun shownSize(id: Long): Size {
        var size: Size? = null
        ImageDecoder.decodeBitmap(ImageDecoder.createSource(resolver, uriOf(id))) { decoder, info, _ ->
            size = info.size
            decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
        }.recycle()
        return checkNotNull(size)
    }

    private fun colorSpace(id: Long): ColorSpace? {
        val bitmap = ImageDecoder.decodeBitmap(ImageDecoder.createSource(resolver, uriOf(id))) { decoder, _, _ ->
            decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
        }
        return bitmap.colorSpace.also { bitmap.recycle() }
    }

    private fun exifOf(id: Long) = checkNotNull(resolver.openInputStream(uriOf(id))).use { ExifInterface(it) }

    private class Row(val values: Map<String, Any?>) {
        fun getString(column: String) = values[column] as String?
        fun getLong(column: String) = values[column] as Long
    }

    private fun row(id: Long): Row {
        val columns = arrayOf(MediaColumns.SIZE, MediaColumns.DATE_TAKEN, MediaColumns.RELATIVE_PATH, MediaColumns.DISPLAY_NAME)
        return checkNotNull(resolver.query(uriOf(id), columns, null, null)).use {
            check(it.moveToFirst()) { "no row for $id" }
            Row(
                mapOf(
                    MediaColumns.SIZE to it.getLong(0),
                    MediaColumns.DATE_TAKEN to if (it.isNull(1)) null else it.getLong(1),
                    MediaColumns.RELATIVE_PATH to it.getString(2),
                    MediaColumns.DISPLAY_NAME to it.getString(3),
                ),
            )
        }
    }

    companion object {
        private const val FILL = "/data/local/tmp/keepsift_fill"

        const val MOTION_XMP = """<x:xmpmeta xmlns:x="adobe:ns:meta/"><rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">""" +
            """<rdf:Description xmlns:GCamera="http://ns.google.com/photos/1.0/camera/" GCamera:MotionPhoto="1"/></rdf:RDF></x:xmpmeta>"""

        /** The app's copies in [COPY_FOLDER], pending ones only or published ones only. */
        fun copiesOf(resolver: ContentResolver, packageName: String, pending: Boolean): List<Long> {
            val args = Bundle().apply {
                putString(ContentResolver.QUERY_ARG_SQL_SELECTION, "${MediaColumns.RELATIVE_PATH} = ? AND ${MediaColumns.OWNER_PACKAGE_NAME} = ?")
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, arrayOf(COPY_FOLDER, packageName))
                putInt(MediaStore.QUERY_ARG_MATCH_PENDING, if (pending) MediaStore.MATCH_ONLY else MediaStore.MATCH_EXCLUDE)
                putString(ContentResolver.QUERY_ARG_SQL_SORT_ORDER, MediaColumns._ID)
            }
            return checkNotNull(resolver.query(MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY), arrayOf(MediaColumns._ID), args, null)).use {
                buildList { while (it.moveToNext()) add(it.getLong(0)) }
            }
        }

        /** Every copy this app wrote, pending or not; the tests run only on test devices (docs/INSTRUMENTED_TEST.md). */
        fun removeCopies(resolver: ContentResolver) {
            val name = TestMedia.context.packageName
            (copiesOf(resolver, name, pending = true) + copiesOf(resolver, name, pending = false)).forEach {
                resolver.delete(uriOf(it), null, null)
            }
        }
    }
}
