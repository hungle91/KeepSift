package com.xocami.keepsift

import com.xocami.keepsift.core.CompressEventsStreamHandler
import com.xocami.keepsift.core.CoreHostApi
import com.xocami.keepsift.core.CoreHostApiImpl
import com.xocami.keepsift.core.PermissionHostApi
import com.xocami.keepsift.core.PermissionHostApiImpl
import com.xocami.keepsift.core.ScanEventsStreamHandler
import com.xocami.keepsift.core.action.ActionExecutor
import com.xocami.keepsift.core.compress.CompressNotification
import com.xocami.keepsift.core.compress.Compressor
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.scan.ScanNotification
import com.xocami.keepsift.core.scan.Scanner
import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private lateinit var permissions: PermissionHostApiImpl
    private lateinit var actions: ActionExecutor
    private var openScanRequested = false
    private var openCompressRequested = false

    override fun onCreate(savedInstanceState: Bundle?) {
        // A recreated activity, or one reopened from Recents, gets the same intent again; only a tap asks.
        val fromHistory = (intent?.flags ?: 0) and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0
        if (savedInstanceState == null && !fromHistory) {
            openScanRequested = intent?.action == ScanNotification.ACTION_OPEN_SCAN
            openCompressRequested = intent?.action == CompressNotification.ACTION_OPEN_COMPRESS
        }
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.action == ScanNotification.ACTION_OPEN_SCAN) openScanRequested = true
        if (intent.action == CompressNotification.ACTION_OPEN_COMPRESS) openCompressRequested = true
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val scanner = Scanner.get(applicationContext)
        val compressor = Compressor.get(applicationContext)
        permissions = PermissionHostApiImpl(this)
        actions = ActionExecutor(this, KeepSiftDatabase.get(applicationContext))
        CoreHostApi.setUp(
            messenger,
            CoreHostApiImpl(
                applicationContext,
                scanner,
                actions,
                compressor,
                { openScanRequested.also { openScanRequested = false } },
                { openCompressRequested.also { openCompressRequested = false } },
            ),
        )
        PermissionHostApi.setUp(messenger, permissions)
        ScanEventsStreamHandler.register(messenger, scanner)
        CompressEventsStreamHandler.register(messenger, compressor)
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (!actions.onActivityResult(requestCode, resultCode)) super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        this.permissions.onRequestPermissionsResult(requestCode)
    }
}
