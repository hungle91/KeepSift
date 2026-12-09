package com.xocami.keepsift.core.scan

import android.content.Context
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.OperationCanceledException
import android.os.SystemClock
import android.util.Log
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.PigeonEventSink
import com.xocami.keepsift.core.ScanCancelled
import com.xocami.keepsift.core.ScanEvent
import com.xocami.keepsift.core.ScanEventsStreamHandler
import com.xocami.keepsift.core.ScanFailed
import com.xocami.keepsift.core.ScanFailure
import com.xocami.keepsift.core.ScanMode
import com.xocami.keepsift.core.ScanProgress
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.compress.Compressor
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.duplicate.MAX_HAMMING
import com.xocami.keepsift.core.duplicate.MIN_HAMMING
import java.util.concurrent.Executor
import java.util.concurrent.Executors

private const val PROGRESS_INTERVAL_MS = 100L

/** Keeps the process alive while a scan runs and shows it in N01 (§10). Called on the main thread. */
interface ScanForeground {
    fun start()
    fun update(progress: ScanProgress)
    fun stop()
}

/**
 * Runs one scan at a time for the whole process and streams it to Flutter (§4). Every scan ends with
 * exactly one [ScanResult], [ScanCancelled] or [ScanFailed]. Call everything on the main thread.
 */
class Scanner(
    private val scan: (mode: ScanMode, maxHamming: Int, cancel: CancellationSignal, onProgress: (stage: ScanStage, done: Int, total: Int) -> Unit) -> ScanResult,
    private val stored: () -> ScanResult?,
    private val foreground: ScanForeground,
    private val compressRunning: () -> Boolean = { false },
    private val worker: Executor = Executors.newSingleThreadExecutor(),
    private val now: () -> Long = SystemClock::elapsedRealtime,
) : ScanEventsStreamHandler() {
    private val main = Handler(Looper.getMainLooper())
    private var running: CancellationSignal? = null
    private var latest: ScanProgress? = null
    private var sink: PigeonEventSink<ScanEvent>? = null

    val isRunning get() = running != null

    /** The latest progress of the running scan; null before the first report and after the end. */
    val progress get() = latest

    /**
     * Throws `busy` while the previous scan, cancelled or not, has not ended, or while photos are being
     * compressed (§5.5). [maxHamming] is T of §5.3, kept within what the calibration allows.
     */
    fun start(mode: ScanMode, maxHamming: Int = MAX_HAMMING) {
        if (running != null) throw FlutterError("busy", "The previous scan has not ended", null)
        if (compressRunning()) throw FlutterError("busy", "Photos are being compressed", null)
        val cancel = CancellationSignal().also { running = it }
        foreground.start()
        worker.execute {
            var sentStage: ScanStage? = null
            var sentAt = 0L
            val end = try {
                scan(mode, maxHamming.coerceIn(MIN_HAMMING, MAX_HAMMING), cancel) { stage, done, total ->
                    val at = now()
                    if (stage != sentStage || done == 0 || done >= total || at - sentAt >= PROGRESS_INTERVAL_MS) {
                        sentStage = stage
                        sentAt = at
                        val progress = ScanProgress(mode, stage, done.toLong(), total.toLong())
                        main.post { send(progress) }
                    }
                }
            } catch (e: OperationCanceledException) {
                ScanCancelled()
            } catch (e: SecurityException) {
                ScanFailed(ScanFailure.NO_ACCESS)
            } catch (e: Throwable) {
                // Throwable: an error from a hashing thread must still end the scan for Flutter.
                Log.e(TAG, "scan failed", e)
                ScanFailed(ScanFailure.FAILED)
            }
            main.post {
                running = null
                latest = null
                foreground.stop()
                sink?.success(end)
            }
        }
    }

    fun cancel() {
        running?.cancel()
    }

    /** Blocking; call off the main thread. */
    fun lastResult(): ScanResult? = stored()

    override fun onListen(p0: Any?, sink: PigeonEventSink<ScanEvent>) {
        this.sink = sink
        latest?.let(sink::success)
    }

    override fun onCancel(p0: Any?) {
        sink = null
    }

    private fun send(progress: ScanProgress) {
        latest = progress
        foreground.update(progress)
        sink?.success(progress)
    }

    companion object {
        private const val TAG = "Scanner"

        /** Set directly only by tests. */
        @Volatile
        internal var instance: Scanner? = null

        /** One per process, so a scan outlives the activity that started it. */
        fun get(context: Context): Scanner = instance ?: synchronized(this) {
            instance ?: run {
                val app = context.applicationContext
                val db = KeepSiftDatabase.get(app)
                val standard = StandardScan(app, db)
                val full = FullLibraryScan(app, db)
                val scan = { mode: ScanMode, maxHamming: Int, cancel: CancellationSignal, onProgress: (ScanStage, Int, Int) -> Unit ->
                    when (mode) {
                        ScanMode.STANDARD -> standard.run(cancel, maxHamming, onProgress)
                        ScanMode.FULL_LIBRARY -> full.run(cancel, maxHamming, onProgress)
                    }
                }
                Scanner(scan, { storedResult(db) }, ScanNotification(app), { Compressor.instance?.isRunning == true })
            }.also { instance = it }
        }
    }
}
