package com.xocami.keepsift.core.compress

import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.IBinder
import android.util.Log

/** Keeps the process alive while photos are compressed; [CompressNotification] starts and stops it (§5.5). */
class CompressService : Service() {
    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val compressor = Compressor.get(this)
        if (intent?.action == ACTION_CANCEL) {
            compressor.cancel()
            if (!compressor.isRunning) stopSelf()
            return START_NOT_STICKY
        }
        // First, even if the run has ended: stopping before startForeground can crash the app.
        try {
            startForeground(CompressNotification.ID, CompressNotification(this).build(compressor.progress), ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC)
        } catch (e: Exception) {
            Log.w(TAG, "compression runs without its foreground service", e)
            stopSelf()
            return START_NOT_STICKY
        }
        isForeground = true
        if (!compressor.isRunning) stopSelf()
        return START_NOT_STICKY
    }

    /** Android 15+: the daily dataSync time is used up. The copies already written stay. */
    override fun onTimeout(startId: Int, fgsType: Int) {
        Compressor.get(this).cancel()
        stopSelf()
    }

    override fun onDestroy() {
        isForeground = false
        super.onDestroy()
    }

    override fun onBind(intent: Intent?): IBinder? = null

    companion object {
        private const val TAG = "CompressService"
        const val ACTION_CANCEL = "com.xocami.keepsift.CANCEL_COMPRESS"

        /** Main thread only. */
        var isForeground = false
            private set
    }
}
