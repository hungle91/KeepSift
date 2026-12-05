package com.xocami.spacesense

import android.app.Activity
import android.content.ContentUris
import android.content.ContentValues
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Debug
import android.os.Environment
import android.os.SystemClock
import android.provider.MediaStore
import android.util.Log
import android.util.Size
import android.view.WindowManager
import android.widget.TextView
import java.io.ByteArrayOutputStream
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicInteger
import kotlin.random.Random

// Debug-only benchmark of loadThumbnail, driven by adb (docs/THUMBNAIL_BENCHMARK.md).
class ThumbProbeActivity : Activity() {
    private val folder = "${Environment.DIRECTORY_PICTURES}/SpaceSenseThumbTest/"
    private val images = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
    private lateinit var output: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        output = TextView(this).apply { fitsSystemWindows = true }
        setContentView(output)
        val command = intent.getStringExtra("run")
        val n = intent.getIntExtra("n", 1000).coerceIn(1, 5000)
        val threads = intent.getIntExtra("threads", 1)
        Thread {
            try {
                when (command) {
                    "seed" -> seed(n)
                    "load" -> load(threads.coerceAtLeast(1))
                    "clean" -> clean()
                    else -> log("pass --es run seed|load|clean")
                }
            } catch (e: Exception) {
                log("$command failed: $e")
            }
        }.start()
    }

    private fun seed(n: Int) {
        // A few 12 MP pictures reused: thumbnails are made per item, not per content.
        val pictures = List(8) { picture(it) }
        val stamp = System.currentTimeMillis()
        repeat(n) { i ->
            val values = ContentValues().apply {
                put(MediaStore.MediaColumns.DISPLAY_NAME, "probe_${stamp}_$i.jpg")
                put(MediaStore.MediaColumns.MIME_TYPE, "image/jpeg")
                put(MediaStore.MediaColumns.RELATIVE_PATH, folder)
            }
            val uri = checkNotNull(contentResolver.insert(images, values))
            checkNotNull(contentResolver.openOutputStream(uri)).use { it.write(pictures[i % pictures.size]) }
            if ((i + 1) % 100 == 0) log("seeded ${i + 1}")
        }
        log("seed done: $n images, ${pictures.sumOf { it.size } / pictures.size / 1024} KB each on average")
    }

    private fun picture(seed: Int): ByteArray {
        val random = Random(seed)
        val bitmap = Bitmap.createBitmap(4000, 3000, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        val paint = Paint()
        fun color() = Color.rgb(random.nextInt(256), random.nextInt(256), random.nextInt(256))
        canvas.drawColor(color())
        repeat(3000) {
            paint.color = color()
            canvas.drawCircle(random.nextInt(4000).toFloat(), random.nextInt(3000).toFloat(), 5f + random.nextInt(120), paint)
        }
        return ByteArrayOutputStream().also {
            bitmap.compress(Bitmap.CompressFormat.JPEG, 90, it)
            bitmap.recycle()
        }.toByteArray()
    }

    private fun load(threads: Int) {
        val uris = uris()
        check(uris.isNotEmpty()) { "seed first" }
        val cores = Runtime.getRuntime().availableProcessors()
        log("${Build.MANUFACTURER} ${Build.MODEL}, API ${Build.VERSION.SDK_INT}, $cores cores")
        log("load ${uris.size} images, $threads thread(s); ${memory()}")
        val pool = Executors.newFixedThreadPool(threads)
        val done = AtomicInteger()
        val failed = AtomicInteger()
        val started = SystemClock.elapsedRealtime()
        val calls = uris.map { uri ->
            pool.submit<Long> {
                val before = SystemClock.elapsedRealtimeNanos()
                try {
                    val thumbnail = contentResolver.loadThumbnail(uri, Size(256, 256), null)
                    if (done.get() == 0) log("first thumbnail ${thumbnail.width}x${thumbnail.height}")
                    thumbnail.recycle()
                } catch (e: Exception) {
                    if (failed.incrementAndGet() == 1) log("first failure: $e")
                }
                val micros = (SystemClock.elapsedRealtimeNanos() - before) / 1000
                val count = done.incrementAndGet()
                if (count % 100 == 0) log("after $count: ${memory()}")
                micros
            }
        }
        val micros = calls.map { it.get() }.sorted()
        val total = SystemClock.elapsedRealtime() - started
        pool.shutdown()
        log(
            "result threads=$threads images=${uris.size} failed=${failed.get()} total=${total}ms " +
                "perImageWall=${total * 1000 / uris.size}us callMean=${micros.sum() / micros.size}us " +
                "callP50=${micros[micros.size / 2]}us callP95=${micros[micros.size * 95 / 100]}us",
        )
    }

    // This process only; thumbnails are generated inside the media provider's process.
    private fun memory(): String {
        val info = Debug.MemoryInfo().also { Debug.getMemoryInfo(it) }
        return "pss=${info.totalPss / 1024}MB"
    }

    private fun uris(): List<Uri> = buildList {
        contentResolver.query(
            images,
            arrayOf(MediaStore.MediaColumns._ID),
            "${MediaStore.MediaColumns.RELATIVE_PATH} = ? AND ${MediaStore.MediaColumns.DISPLAY_NAME} GLOB ?",
            arrayOf(folder, "probe_*"),
            MediaStore.MediaColumns._ID,
        )?.use {
            while (it.moveToNext()) add(ContentUris.withAppendedId(images, it.getLong(0)))
        }
    }

    // Own images only, so the system deletes them without a dialog.
    private fun clean() {
        val deleted = uris().sumOf { contentResolver.delete(it, null, null) }
        log("clean done: $deleted deleted, ${uris().size} left")
    }

    private fun log(message: String) {
        Log.i("ThumbProbe", message)
        runOnUiThread { output.text = "$message\n${output.text}" }
    }
}
