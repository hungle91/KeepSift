package com.xocami.keepsift

import com.xocami.keepsift.core.CoreHostApi
import com.xocami.keepsift.core.CoreHostApiImpl
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        CoreHostApi.setUp(flutterEngine.dartExecutor.binaryMessenger, CoreHostApiImpl(applicationContext))
    }
}
