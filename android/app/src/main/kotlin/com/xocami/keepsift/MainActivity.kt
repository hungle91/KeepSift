package com.xocami.keepsift

import com.xocami.keepsift.core.CoreHostApi
import com.xocami.keepsift.core.CoreHostApiImpl
import com.xocami.keepsift.core.ScanEventsStreamHandler
import com.xocami.keepsift.core.scan.Scanner
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        val scanner = Scanner.get(applicationContext)
        CoreHostApi.setUp(messenger, CoreHostApiImpl(applicationContext, scanner))
        ScanEventsStreamHandler.register(messenger, scanner)
    }
}
