package com.xocami.keepsift.core

import androidx.test.core.app.ActivityScenario
import androidx.test.ext.junit.runners.AndroidJUnit4
import com.xocami.keepsift.ActionTestActivity
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.ScanSummaryEntry
import com.xocami.keepsift.core.scan.Scanner
import org.junit.Assert.assertEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

/**
 * A scan without photo access. Revoking the permission kills the process, so the host revokes it
 * before this run (docs/INSTRUMENTED_TEST.md); with other access it is skipped.
 */
@RunWith(AndroidJUnit4::class)
class NoAccessTest {
    @Before
    fun onlyWithoutAccess() = TestMedia.requireAccess(MediaPermission.DENIED)

    @Test
    fun scanFailsWithNoAccessAndKeepsTheLastResult() {
        val db = KeepSiftDatabase.get(TestMedia.context)
        db.dupGroups().saveScan(emptyList(), ScanSummaryEntry(completedAt = 1, scannedCount = 7, skippedCount = 3))
        val kept = ScanResult(groups = emptyList(), bytesReclaimable = 0, scannedCount = 7, skippedCount = 3)

        ActivityScenario.launch(ActionTestActivity::class.java).use {
            assertEquals(ScanFailed(ScanFailure.NO_ACCESS), TestMedia.scan())
            assertEquals(kept, Scanner.get(TestMedia.context).lastResult())
            TestMedia.waitFor("the scan service to stop") { (!TestMedia.scanServiceRunning()).takeIf { it } }
        }
    }
}
