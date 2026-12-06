package com.xocami.keepsift.core.scan

import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.IBinder
import android.util.Log

/** Keeps the process alive while a scan runs; [ScanNotification] starts and stops it (§10). */
class ScanService : Service() {
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val scanner = Scanner.get(this)
        if (intent?.action == ACTION_CANCEL) {
            scanner.cancel()
            if (!scanner.isRunning) stopSelf()
            return START_NOT_STICKY
        }
        // First, even if the scan has ended: stopping before startForeground can crash the app.
        try {
            startForeground(ScanNotification.ID, ScanNotification(this).build(scanner.progress), ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC)
        } catch (e: Exception) {
            Log.w(TAG, "scan runs without its foreground service", e)
            stopSelf()
            return START_NOT_STICKY
        }
        isForeground = true
        if (!scanner.isRunning) stopSelf()
        return START_NOT_STICKY
    }

    /** Android 15+: the daily dataSync time is used up. The index keeps what was done. */
    override fun onTimeout(startId: Int, fgsType: Int) {
        Scanner.get(this).cancel()
        stopSelf()
    }

    override fun onDestroy() {
        isForeground = false
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    companion object {
        private const val TAG = "ScanService"
        const val ACTION_CANCEL = "com.xocami.keepsift.CANCEL_SCAN"

        /** Main thread only. */
        var isForeground = false
            private set
    }
}
