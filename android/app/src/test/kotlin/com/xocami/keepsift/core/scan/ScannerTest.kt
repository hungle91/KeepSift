package com.xocami.keepsift.core.scan

import android.os.CancellationSignal
import android.os.Looper
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.PigeonEventSink
import com.xocami.keepsift.core.ScanCancelled
import com.xocami.keepsift.core.ScanEvent
import com.xocami.keepsift.core.ScanFailed
import com.xocami.keepsift.core.ScanFailure
import com.xocami.keepsift.core.ScanMode
import com.xocami.keepsift.core.ScanProgress
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import io.flutter.plugin.common.EventChannel
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import java.util.concurrent.Executor

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class ScannerTest {
    private val result = ScanResult(groups = emptyList(), bytesReclaimable = 0, scannedCount = 3, skippedCount = 0)
    private val tasks = ArrayDeque<Runnable>()
    private var clock = 0L

    /** The scan body: gets the cancel signal and a progress callback taking the time of each report. */
    private var body: (CancellationSignal, (ScanStage, Int, Int, Long) -> Unit) -> ScanResult = { _, _ -> result }

    /** What the scanner asked of the foreground service, in order. */
    private val foreground = mutableListOf<Any>()

    private val thresholds = mutableListOf<Int>()

    private var compressRunning = false

    private val scanner = Scanner(
        scan = { _, maxHamming, cancel, onProgress ->
            thresholds += maxHamming
            body(cancel) { stage, done, total, at -> clock = at; onProgress(stage, done, total) } },
        stored = { null },
        foreground = object : ScanForeground {
            override fun start() {
                foreground += "start"
            }

            override fun update(progress: ScanProgress) {
                foreground += progress
            }

            override fun stop() {
                foreground += "stop"
            }
        },
        compressRunning = { compressRunning },
        worker = Executor { tasks += it },
        now = { clock },
    )

    private val received = mutableListOf<ScanEvent>()
    private fun listen() = scanner.onListen(null, PigeonEventSink(Sink(received)))

    private class Sink(val received: MutableList<ScanEvent>) : EventChannel.EventSink {
        override fun success(event: Any?) {
            received += event as ScanEvent
        }

        override fun error(errorCode: String?, errorMessage: String?, errorDetails: Any?) = error("unexpected $errorCode")

        override fun endOfStream() = error("unexpected end")
    }

    /** Runs the queued scan on its worker, then delivers what it posted to the main thread. */
    private fun finishScan() {
        tasks.removeFirst().run()
        shadowOf(Looper.getMainLooper()).idle()
    }

    private fun progress(stage: ScanStage, done: Int, total: Int) = ScanProgress(ScanMode.STANDARD, stage, done.toLong(), total.toLong())

    @Test
    fun `progress is sent at most every 100 ms, with every start and end of a stage, then the result`() {
        body = { _, report ->
            report(ScanStage.INDEXING, 0, 3, 0)
            report(ScanStage.INDEXING, 1, 3, 50)
            report(ScanStage.INDEXING, 2, 3, 100)
            report(ScanStage.INDEXING, 3, 3, 110)
            report(ScanStage.QUICK_HASH, 0, 0, 120)
            result
        }
        listen()

        scanner.start(ScanMode.STANDARD)
        finishScan()

        val expected = listOf(
            progress(ScanStage.INDEXING, 0, 3),
            progress(ScanStage.INDEXING, 2, 3),
            progress(ScanStage.INDEXING, 3, 3),
            progress(ScanStage.QUICK_HASH, 0, 0),
            result,
        )
        assertEquals(expected, received)
    }

    @Test
    fun `the scan gets T, kept within 4 and 6`() {
        listen()

        for (asked in listOf(5, 1, 99)) {
            scanner.start(ScanMode.FULL_LIBRARY, asked)
            finishScan()
        }
        scanner.start(ScanMode.STANDARD)
        finishScan()

        assertEquals(listOf(5, 4, 6, 6), thresholds)
    }

    @Test
    fun `a second scan is refused until the first has ended`() {
        listen()
        scanner.start(ScanMode.STANDARD)

        val error = assertThrows(FlutterError::class.java) { scanner.start(ScanMode.STANDARD) }
        assertEquals("busy", error.code)

        scanner.cancel()
        assertThrows(FlutterError::class.java) { scanner.start(ScanMode.STANDARD) }

        finishScan()
        scanner.start(ScanMode.STANDARD)
        finishScan()
        assertEquals(listOf(result, result), received)
    }

    @Test
    fun `a scan is refused while photos are being compressed`() {
        compressRunning = true

        assertEquals("busy", assertThrows(FlutterError::class.java) { scanner.start(ScanMode.STANDARD) }.code)
        assertTrue(tasks.isEmpty())
        assertEquals(emptyList<Any>(), foreground)
    }

    @Test
    fun `a cancel ends the scan with ScanCancelled`() {
        body = { cancel, _ ->
            cancel.throwIfCanceled()
            result
        }
        listen()

        scanner.start(ScanMode.STANDARD)
        scanner.cancel()
        finishScan()

        assertEquals(1, received.size)
        assertTrue(received.single() is ScanCancelled)
    }

    @Test
    fun `missing access and other errors end the scan with ScanFailed`() {
        listen()
        body = { _, _ -> throw SecurityException("no photo and video access") }
        scanner.start(ScanMode.STANDARD)
        finishScan()
        body = { _, _ -> throw IllegalStateException("query returned null") }
        scanner.start(ScanMode.STANDARD)
        finishScan()

        assertEquals(listOf(ScanFailed(ScanFailure.NO_ACCESS), ScanFailed(ScanFailure.FAILED)), received)
    }

    @Test
    fun `a new listener first gets the latest progress of a running scan, and nothing once it has ended`() {
        val late = mutableListOf<ScanEvent>()
        body = { _, report ->
            report(ScanStage.BURST, 0, 2, 0)
            report(ScanStage.BURST, 1, 2, 200)
            shadowOf(Looper.getMainLooper()).idle()
            scanner.onListen(null, PigeonEventSink(Sink(late)))
            result
        }
        listen()

        scanner.start(ScanMode.STANDARD)
        finishScan()

        assertEquals(listOf(progress(ScanStage.BURST, 1, 2), result), late)
        val afterEnd = mutableListOf<ScanEvent>()
        scanner.onListen(null, PigeonEventSink(Sink(afterEnd)))
        assertEquals(emptyList<ScanEvent>(), afterEnd)
    }

    @Test
    fun `the foreground starts with the scan, follows the progress sent, and stops once at each end`() {
        body = { _, report ->
            report(ScanStage.INDEXING, 0, 2, 0)
            report(ScanStage.INDEXING, 1, 2, 50)
            report(ScanStage.INDEXING, 2, 2, 60)
            result
        }
        scanner.start(ScanMode.STANDARD)
        assertTrue(scanner.isRunning)
        assertEquals(listOf<Any>("start"), foreground)
        finishScan()

        body = { cancel, _ ->
            cancel.throwIfCanceled()
            result
        }
        scanner.start(ScanMode.STANDARD)
        scanner.cancel()
        finishScan()

        body = { _, _ -> throw IllegalStateException("query returned null") }
        scanner.start(ScanMode.STANDARD)
        finishScan()

        val expected = listOf<Any>(
            "start", progress(ScanStage.INDEXING, 0, 2), progress(ScanStage.INDEXING, 2, 2), "stop",
            "start", "stop",
            "start", "stop",
        )
        assertEquals(expected, foreground)
        assertFalse(scanner.isRunning)
    }

    @Test
    fun `progress shows the latest report of a running scan, and null once it has ended`() {
        body = { _, report ->
            report(ScanStage.BURST, 1, 2, 0)
            shadowOf(Looper.getMainLooper()).idle()
            assertEquals(progress(ScanStage.BURST, 1, 2), scanner.progress)
            result
        }
        scanner.start(ScanMode.STANDARD)
        finishScan()

        assertNull(scanner.progress)
    }
}
