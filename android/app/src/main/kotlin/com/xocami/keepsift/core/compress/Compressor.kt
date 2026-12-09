package com.xocami.keepsift.core.compress

import android.content.Context
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.os.OperationCanceledException
import android.os.SystemClock
import android.util.Log
import com.xocami.keepsift.core.CompressEvent
import com.xocami.keepsift.core.CompressEventsStreamHandler
import com.xocami.keepsift.core.CompressFinished
import com.xocami.keepsift.core.CompressLevel
import com.xocami.keepsift.core.CompressProgress
import com.xocami.keepsift.core.CompressStop
import com.xocami.keepsift.core.CompressedPair
import com.xocami.keepsift.core.db.CompressedEntry
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.PigeonEventSink
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.index.MediaIndexer
import com.xocami.keepsift.core.scan.Scanner
import java.util.concurrent.Executor
import java.util.concurrent.Executors

private const val PROGRESS_INTERVAL_MS = 100L

/** Keeps the process alive while photos are compressed and shows it in N04 (§5.5). Called on the main thread. */
interface CompressForeground {
    fun start()
    fun update(progress: CompressProgress)
    fun stop()
}

/**
 * Runs one compression at a time for the whole process and streams it to Flutter, as [com.xocami.keepsift.core.scan.Scanner]
 * does for scans (§5.5). Every run ends with exactly one [CompressFinished]. Call everything on the main thread.
 */
class Compressor(
    private val compress: (ids: List<Long>, level: CompressLevel, cancel: CancellationSignal, onProgress: (done: Int, total: Int) -> Unit) -> CompressFinished,
    private val foreground: CompressForeground,
    private val scanRunning: () -> Boolean,
    private val worker: Executor = Executors.newSingleThreadExecutor(),
    private val now: () -> Long = SystemClock::elapsedRealtime,
) : CompressEventsStreamHandler() {
    private val main = Handler(Looper.getMainLooper())
    private var running: CancellationSignal? = null
    private var latest: CompressProgress? = null

    /** The end of a run no one listened to, as when the activity was gone; the next listener gets it once. */
    private var unheard: CompressFinished? = null
    private var sink: PigeonEventSink<CompressEvent>? = null

    val isRunning get() = running != null

    /** The latest progress of the running compression; null before the first report and after the end. */
    val progress get() = latest

    /** Throws `busy` while the previous run, cancelled or not, has not ended, or while a scan runs (§5.5). */
    fun start(ids: List<Long>, level: CompressLevel) {
        if (running != null || scanRunning()) throw FlutterError("busy", "A compression or a scan is running", null)
        val cancel = CancellationSignal().also { running = it }
        unheard = null
        foreground.start()
        worker.execute {
            var sentAt = 0L
            val end = try {
                compress(ids, level, cancel) { done, total ->
                    val at = now()
                    if (done == 0 || done >= total || at - sentAt >= PROGRESS_INTERVAL_MS) {
                        sentAt = at
                        val progress = CompressProgress(done.toLong(), total.toLong())
                        main.post { send(progress) }
                    }
                }
            } catch (e: OperationCanceledException) {
                ended(CompressStop.CANCELLED)
            } catch (e: SecurityException) {
                ended(CompressStop.NO_ACCESS)
            } catch (e: Throwable) {
                Log.e(TAG, "compression failed", e)
                ended(CompressStop.FAILED)
            }
            main.post {
                running = null
                latest = null
                foreground.stop()
                sink?.success(end) ?: run { unheard = end }
            }
        }
    }

    fun cancel() {
        running?.cancel()
    }

    override fun onListen(p0: Any?, sink: PigeonEventSink<CompressEvent>) {
        this.sink = sink
        latest?.let(sink::success)
        unheard?.let(sink::success)
        unheard = null
    }

    override fun onCancel(p0: Any?) {
        sink = null
    }

    private fun send(progress: CompressProgress) {
        latest = progress
        foreground.update(progress)
        sink?.success(progress)
    }

    private fun ended(stop: CompressStop) = CompressFinished(emptyList(), 0, 0, stop)

    companion object {
        private const val TAG = "Compressor"

        /** Set directly only by tests. */
        @Volatile
        internal var instance: Compressor? = null

        /** One per process, so a run outlives the activity that started it. */
        fun get(context: Context): Compressor = instance ?: synchronized(this) {
            instance ?: run {
                val app = context.applicationContext
                val compressed = KeepSiftDatabase.get(app).compressed()
                val engine = CompressEngine(app, alreadyCompressed = { compressed.valid().mapTo(HashSet()) { it.mediaId } })
                val compress = { ids: List<Long>, level: CompressLevel, cancel: CancellationSignal, onProgress: (Int, Int) -> Unit ->
                    engine.run(ids, level, cancel, onProgress).also {
                        try {
                            compressed.upsert(it.pairs.toEntries(System.currentTimeMillis()))
                            // A mark counts only for photos the index holds with the same size and date (§6), and a scan may not have seen these yet.
                            if (it.pairs.isNotEmpty()) MediaIndexer(app, KeepSiftDatabase.get(app)).refresh()
                        } catch (e: Exception) {
                            Log.e(TAG, "recording the compressed pairs failed", e)
                        }
                    }
                }
                Compressor(compress, CompressNotification(app), { Scanner.instance?.isRunning == true })
            }.also { instance = it }
        }
    }
}

/** Both halves of each pair, for the `compressed` table (§6); a copy MediaStore did not give back has no date to match and is left out. */
internal fun List<CompressedPair>.toEntries(ts: Long) = filter { it.copyDateModified != 0L }.flatMap {
    listOf(
        CompressedEntry(it.originalId, it.copyId, it.originalSize, it.originalDateModified, ts),
        CompressedEntry(it.copyId, it.originalId, it.copySize, it.copyDateModified, ts),
    )
}
