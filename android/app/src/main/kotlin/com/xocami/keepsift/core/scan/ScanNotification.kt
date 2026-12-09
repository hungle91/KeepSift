package com.xocami.keepsift.core.scan

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.util.Log
import com.xocami.keepsift.MainActivity
import com.xocami.keepsift.R
import com.xocami.keepsift.core.ScanProgress
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.locale.AppLocale
import java.text.NumberFormat

private const val TAG = "ScanNotification"
private const val CHANNEL = "scan"
private const val UPDATE_INTERVAL_MS = 1000L

/** N01: starts [ScanService] for a scan and keeps its notification up to date (§10, SCREENS N01). */
class ScanNotification(
    private val context: Context,
    private val now: () -> Long = SystemClock::elapsedRealtime,
) : ScanForeground {
    private val manager = context.getSystemService(NotificationManager::class.java)
    private val service = Intent(context, ScanService::class.java)
    private val main = Handler(Looper.getMainLooper())
    private var started = false
    private var updatedAt = 0L
    private var pending: ScanProgress? = null
    private val flush = Runnable { pending?.let(::post) }

    override fun start() {
        manager.createNotificationChannel(
            NotificationChannel(CHANNEL, AppLocale.localized(context).getString(R.string.scanNotificationChannel), NotificationManager.IMPORTANCE_LOW),
        )
        started = try {
            context.startForegroundService(service)
            true
        } catch (e: Exception) {
            Log.w(TAG, "scan runs without its foreground service", e)
            false
        }
        updatedAt = 0L
    }

    override fun update(progress: ScanProgress) {
        if (!started) return
        pending = progress
        val wait = updatedAt + UPDATE_INTERVAL_MS - now()
        // The last report of a burst still shows, a second later at most.
        if (wait > 0) {
            if (!main.hasCallbacks(flush)) main.postDelayed(flush, wait)
        } else {
            main.removeCallbacks(flush)
            post(progress)
        }
    }

    private fun post(progress: ScanProgress) {
        pending = null
        updatedAt = now()
        // Without the service a posted N01 would outlive the scan if the process dies.
        if (ScanService.isForeground) manager.notify(ID, build(progress))
    }

    override fun stop() {
        if (!started) return
        started = false
        main.removeCallbacks(flush)
        pending = null
        // Stopped before startForeground, the service crashes the app (Android 15+); once there, it stops itself.
        if (ScanService.isForeground) context.stopService(service)
    }

    fun build(progress: ScanProgress?): Notification {
        val open = Intent(context, MainActivity::class.java)
            .setAction(ACTION_OPEN_SCAN)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        val cancel = Intent(service).setAction(ScanService.ACTION_CANCEL)
        val strings = AppLocale.localized(context)
        val builder = Notification.Builder(context, CHANNEL)
            .setSmallIcon(R.drawable.ic_notification)
            .setContentTitle(strings.getString(R.string.scanNotificationTitle))
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(PendingIntent.getActivity(context, 0, open, PendingIntent.FLAG_IMMUTABLE))
            .addAction(
                Notification.Action.Builder(
                    null,
                    strings.getString(R.string.scanCancelButton),
                    PendingIntent.getService(context, 0, cancel, PendingIntent.FLAG_IMMUTABLE),
                ).build(),
            )
        if (progress == null) return builder.setProgress(0, 0, true).build()
        val stage = strings.getString(stageName(progress.stage))
        if (progress.total <= 0) return builder.setContentText(stage).setProgress(0, 0, true).build()
        val format = NumberFormat.getIntegerInstance(strings.resources.configuration.locales[0])
        return builder
            .setContentText(
                strings.getString(R.string.scanNotificationProgress, stage, format.format(progress.done), format.format(progress.total)),
            )
            .setProgress(progress.total.toInt(), progress.done.toInt(), false)
            .build()
    }

    companion object {
        const val ID = 1
        const val ACTION_OPEN_SCAN = "com.xocami.keepsift.OPEN_SCAN"

        private fun stageName(stage: ScanStage) = when (stage) {
            ScanStage.INDEXING -> R.string.scanStageIndexing
            ScanStage.QUICK_HASH -> R.string.scanStageQuickHash
            ScanStage.FULL_HASH -> R.string.scanStageFullHash
            ScanStage.BURST -> R.string.scanStageBurst
            ScanStage.ANALYZE -> R.string.scanStageAnalyze
            ScanStage.COMPARE -> R.string.scanStageCompare
        }
    }
}
