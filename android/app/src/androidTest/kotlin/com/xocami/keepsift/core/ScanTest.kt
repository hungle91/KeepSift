package com.xocami.keepsift.core

import android.os.CancellationSignal
import androidx.test.core.app.ActivityScenario
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.rule.GrantPermissionRule
import com.xocami.keepsift.ActionTestActivity
import com.xocami.keepsift.core.TestMedia.appPhoto
import com.xocami.keepsift.core.TestMedia.jpeg
import com.xocami.keepsift.core.TestMedia.shellPhoto
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.duplicate.ExactGroupFinder
import com.xocami.keepsift.core.duplicate.ThumbnailHasher
import com.xocami.keepsift.core.index.MediaIndexer
import com.xocami.keepsift.core.index.visualPermissions
import com.xocami.keepsift.core.scan.StandardScan
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith

/** The standard scan on the real MediaStore, with full photo access (§11 item 4). */
@RunWith(AndroidJUnit4::class)
class ScanTest {
    @get:Rule
    val access: GrantPermissionRule = GrantPermissionRule.grant(*visualPermissions())

    private val db = KeepSiftDatabase.get(TestMedia.context)

    @Before
    fun setUp() = TestMedia.clear()

    @After
    fun tearDown() {
        TestMedia.setPhotoOp("allow")
        TestMedia.clear()
    }

    @Test
    fun findsExactAndBurstGroupsAndSkipsNothing() {
        // The service needs a visible activity to start in the foreground.
        ActivityScenario.launch(ActionTestActivity::class.java).use {
            val before = TestMedia.scan() as ScanResult
            val copy = jpeg(1, "2024:03:01 09:00:00")
            val exact = listOf(appPhoto("exact_a.jpg", copy), appPhoto("exact_b.jpg", copy))
            val burst = listOf(
                appPhoto("burst_1.jpg", jpeg(2, "2024:06:01 12:00:00")),
                appPhoto("burst_2.jpg", jpeg(2, "2024:06:01 12:00:04", shift = 6)),
            )
            val single = appPhoto("single.jpg", jpeg(3, "2024:06:01 12:00:08"))

            val result = TestMedia.scan() as ScanResult

            val groups = result.groups.associate { it.memberIds to it.type }
            assertEquals(GroupType.EXACT, groups[exact.sorted()])
            assertEquals(GroupType.BURST, groups[burst.sorted()])
            assertFalse(result.groups.any { single in it.memberIds })
            assertEquals(before.scannedCount + 5, result.scannedCount)
            assertEquals(before.skippedCount, result.skippedCount)
            TestMedia.waitFor("the scan service to stop") { (!TestMedia.scanServiceRunning()).takeIf { it } }
        }
    }

    @Test
    fun photoAccessLostAfterIndexingSkipsWhatItCannotRead() {
        val before = StandardScan(TestMedia.context, db).run(CancellationSignal()) { _, _, _ -> }
        val copy = jpeg(4)
        val owned = listOf(appPhoto("owned_a.jpg", copy), appPhoto("owned_b.jpg", copy))
        val other = jpeg(5)
        val shell = listOf(shellPhoto("shell_a.jpg", other), shellPhoto("shell_b.jpg", other))
        val indexer = MediaIndexer(TestMedia.context, db)
        val scan = StandardScan(
            db,
            { cancel, onProgress -> indexer.refresh(cancel, onProgress).also { TestMedia.setPhotoOp("ignore") } },
            ExactGroupFinder(TestMedia.context, db),
            ThumbnailHasher(TestMedia.context, db),
        )

        val result = scan.run(CancellationSignal()) { _, _, _ -> }

        assertTrue(db.mediaIndex().all().map { it.mediaId }.containsAll(shell))
        assertEquals(before.skippedCount + shell.size, result.skippedCount)
        assertTrue(result.groups.any { it.type == GroupType.EXACT && it.memberIds == owned.sorted() })
        assertFalse(result.groups.any { it.memberIds.any(shell::contains) })
    }
}
