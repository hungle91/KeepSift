package com.xocami.keepsift

import com.xocami.keepsift.core.CoreHostApi
import com.xocami.keepsift.core.CoreHostApiImpl
import com.xocami.keepsift.core.PermissionHostApi
import com.xocami.keepsift.core.PermissionHostApiImpl
import com.xocami.keepsift.core.ScanEventsStreamHandler
import com.xocami.keepsift.core.scan.Scanner
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    private lateinit var permissions: PermissionHostApiImpl

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val scanner = Scanner.get(applicationContext)
        permissions = PermissionHostApiImpl(this)
        CoreHostApi.setUp(messenger, CoreHostApiImpl(applicationContext, scanner))
        PermissionHostApi.setUp(messenger, permissions)
        ScanEventsStreamHandler.register(messenger, scanner)
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        this.permissions.onRequestPermissionsResult(requestCode)
    }
}
