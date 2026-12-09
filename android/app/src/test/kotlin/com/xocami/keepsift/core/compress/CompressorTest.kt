package com.xocami.keepsift.core.compress

import android.os.CancellationSignal
import android.os.Looper
import android.os.OperationCanceledException
import com.xocami.keepsift.core.CompressEvent
import com.xocami.keepsift.core.CompressFinished
import com.xocami.keepsift.core.CompressLevel
import com.xocami.keepsift.core.CompressProgress
import com.xocami.keepsift.core.CompressStop
import com.xocami.keepsift.core.CompressedPair
import com.xocami.keepsift.core.db.CompressedEntry
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.PigeonEventSink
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
class CompressorTest {
    private val pair = CompressedPair(1, 4_000_000, 100, 2, 1_500_000, 200)
    private val done = CompressFinished(listOf(pair), noGain = 0, unreadable = 0, stop = CompressStop.COMPLETED)
    private val tasks = ArrayDeque<Runnable>()
    private var clock = 0L
    private var scanRunning = false

    /** The compression body: gets the cancel signal and a progress callback taking the time of each report. */
    private var body: (CancellationSignal, (Int, Int, Long) -> Unit) -> CompressFinished = { _, _ -> done }
    private val asked = mutableListOf<Pair<List<Long>, CompressLevel>>()
    private val foreground = mutableListOf<Any>()

    private val compressor = Compressor(
        compress = { ids, level, cancel, onProgress ->
            asked += ids to level
            body(cancel) { done, total, at -> clock = at; onProgress(done, total) }
        },
        foreground = object : CompressForeground {
            override fun start() {
                foreground += "start"
            }

            override fun update(progress: CompressProgress) {
                foreground += progress
            }

            override fun stop() {
                foreground += "stop"
            }
        },
        scanRunning = { scanRunning },
        worker = Executor { tasks += it },
        now = { clock },
    )

    private val received = mutableListOf<CompressEvent>()
    private fun listen(into: MutableList<CompressEvent> = received) = compressor.onListen(null, PigeonEventSink(Sink(into)))

    private class Sink(val received: MutableList<CompressEvent>) : EventChannel.EventSink {
        override fun success(event: Any?) {
            received += event as CompressEvent
        }

        override fun error(errorCode: String?, errorMessage: String?, errorDetails: Any?) = error("unexpected $errorCode")

        override fun endOfStream() = error("unexpected end")
    }

    private fun finish() {
        tasks.removeFirst().run()
        shadowOf(Looper.getMainLooper()).idle()
    }

    private fun failed(stop: CompressStop) = CompressFinished(emptyList(), 0, 0, stop)

    @Test
    fun `the run gets the ids and level, sends progress at most every 100 ms with its first and last report, then the end`() {
        body = { _, report ->
            report(0, 3, 0)
            report(1, 3, 50)
            report(2, 3, 100)
            report(3, 3, 110)
            done
        }
        listen()

        compressor.start(listOf(1, 5), CompressLevel.MAX)
        finish()

        assertEquals(listOf(listOf(1L, 5L) to CompressLevel.MAX), asked)
        assertEquals(listOf(CompressProgress(0, 3), CompressProgress(2, 3), CompressProgress(3, 3), done), received)
    }

    @Test
    fun `a second run is refused until the first has ended`() {
        listen()
        compressor.start(listOf(1), CompressLevel.SAFE)

        assertEquals("busy", assertThrows(FlutterError::class.java) { compressor.start(listOf(1), CompressLevel.SAFE) }.code)
        compressor.cancel()
        assertThrows(FlutterError::class.java) { compressor.start(listOf(1), CompressLevel.SAFE) }

        finish()
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()
        assertEquals(listOf<CompressEvent>(done, done), received)
    }

    @Test
    fun `a run is refused while a scan runs`() {
        scanRunning = true

        assertEquals("busy", assertThrows(FlutterError::class.java) { compressor.start(listOf(1), CompressLevel.SAFE) }.code)
        assertTrue(tasks.isEmpty())
        assertEquals(emptyList<Any>(), foreground)
    }

    @Test
    fun `cancel reaches the run, and a cancel it throws ends it as cancelled`() {
        body = { cancel, _ ->
            cancel.throwIfCanceled()
            done
        }
        listen()

        compressor.start(listOf(1), CompressLevel.SAFE)
        compressor.cancel()
        finish()

        assertEquals(listOf<CompressEvent>(failed(CompressStop.CANCELLED)), received)
    }

    @Test
    fun `missing access and other errors end the run as noAccess and failed`() {
        listen()
        body = { _, _ -> throw SecurityException("no photo access") }
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()
        body = { _, _ -> throw IllegalStateException("query returned null") }
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()

        assertEquals(listOf<CompressEvent>(failed(CompressStop.NO_ACCESS), failed(CompressStop.FAILED)), received)
    }

    @Test
    fun `a new listener first gets the latest progress of a running compression, and nothing once it has ended`() {
        val late = mutableListOf<CompressEvent>()
        body = { _, report ->
            report(0, 2, 0)
            report(1, 2, 200)
            shadowOf(Looper.getMainLooper()).idle()
            listen(late)
            assertEquals(CompressProgress(1, 2), compressor.progress)
            done
        }
        listen()

        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()

        assertEquals(listOf(CompressProgress(1, 2), done), late)
        assertNull(compressor.progress)
        val afterEnd = mutableListOf<CompressEvent>()
        listen(afterEnd)
        assertEquals(emptyList<CompressEvent>(), afterEnd)
    }

    @Test
    fun `the foreground starts with the run, follows the progress sent, and stops once at each end`() {
        body = { _, report ->
            report(0, 1, 0)
            report(1, 1, 10)
            done
        }
        compressor.start(listOf(1), CompressLevel.SAFE)
        assertTrue(compressor.isRunning)
        finish()
        body = { _, _ -> throw OperationCanceledException() }
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()

        val expected = listOf<Any>("start", CompressProgress(0, 1), CompressProgress(1, 1), "stop", "start", "stop")
        assertEquals(expected, foreground)
        assertFalse(compressor.isRunning)
    }

    @Test
    fun `an end no one heard goes once to the next listener`() {
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()

        listen()
        val again = mutableListOf<CompressEvent>()
        listen(again)

        assertEquals(listOf<CompressEvent>(done), received)
        assertEquals(emptyList<CompressEvent>(), again)
    }

    @Test
    fun `an end that was heard is not sent again, and a new run drops an unheard one`() {
        listen()
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()
        compressor.onCancel(null)
        val late = mutableListOf<CompressEvent>()
        listen(late)
        assertEquals(emptyList<CompressEvent>(), late)

        compressor.onCancel(null)
        compressor.start(listOf(1), CompressLevel.SAFE)
        finish()
        body = { _, _ -> throw IllegalStateException("query returned null") }
        compressor.start(listOf(2), CompressLevel.SAFE)
        val next = mutableListOf<CompressEvent>()
        listen(next)
        finish()

        assertEquals(listOf<CompressEvent>(failed(CompressStop.FAILED)), next)
    }

    @Test
    fun aPairBecomesOneRowForEachHalf() {
        assertEquals(
            listOf(CompressedEntry(1, 2, 4_000_000, 100, 7), CompressedEntry(2, 1, 1_500_000, 200, 7)),
            listOf(pair).toEntries(7),
        )
    }
}
