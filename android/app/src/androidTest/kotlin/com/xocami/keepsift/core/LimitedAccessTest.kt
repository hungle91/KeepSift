package com.xocami.keepsift.core

import android.os.CancellationSignal
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.xocami.keepsift.core.TestMedia.appPhoto
import com.xocami.keepsift.core.TestMedia.jpeg
import com.xocami.keepsift.core.TestMedia.shellPhoto
import com.xocami.keepsift.core.compress.CompressEngine
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.scan.StandardScan
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

/**
 * Android 14+ with "Select photos" and nothing selected. The host sets that access before this run
 * (docs/INSTRUMENTED_TEST.md); with any other access it is skipped.
 */
@RunWith(AndroidJUnit4::class)
class LimitedAccessTest {
    private val db = KeepSiftDatabase.get(TestMedia.context)

    @Before
    fun setUp() {
        TestMedia.requireAccess(MediaPermission.LIMITED)
        TestMedia.clear()
    }

    @After
    fun tearDown() = TestMedia.clear()

    @Test
    fun scanSeesOnlyTheAppsOwnPhotos() {
        val copy = jpeg(8)
        val owned = listOf(appPhoto("limited_a.jpg", copy), appPhoto("limited_b.jpg", copy))
        val before = scan()
        val other = jpeg(9)
        val shell = listOf(shellPhoto("limited_shell_a.jpg", other), shellPhoto("limited_shell_b.jpg", other))

        val result = scan()

        val indexed = db.mediaIndex().all().map { it.mediaId }
        assertTrue(indexed.containsAll(owned))
        assertFalse(indexed.any(shell::contains))
        assertTrue(result.groups.any { it.type == GroupType.EXACT && it.memberIds == owned.sorted() })
        assertEquals(before.scannedCount, result.scannedCount)
        assertEquals(before.skippedCount, result.skippedCount)
    }

    @Test
    fun compressionWorksOnTheAppsOwnPhotos() {
        val original = appPhoto("limited_compress.jpg", TestMedia.noisyJpeg(1600, 1200))

        val end = CompressEngine(TestMedia.context).run(listOf(original), CompressLevel.MAX, CancellationSignal()) { _, _ -> }

        try {
            assertEquals(CompressStop.COMPLETED, end.stop)
            assertEquals(listOf(original), end.pairs.map { it.originalId })
        } finally {
            CompressTest.removeCopies(TestMedia.context.contentResolver)
        }
    }

    private fun scan() = StandardScan(TestMedia.context, db).run(CancellationSignal()) { _, _, _ -> }
}
