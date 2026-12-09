package com.xocami.keepsift.core

import android.app.ActivityManager
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.ColorSpace
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Shader
import android.media.ExifInterface
import android.media.MediaScannerConnection
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.ParcelFileDescriptor
import android.provider.MediaStore
import androidx.test.platform.app.InstrumentationRegistry
import com.xocami.keepsift.core.index.visualAccess
import com.xocami.keepsift.core.scan.ScanService
import com.xocami.keepsift.core.scan.Scanner
import io.flutter.plugin.common.EventChannel
import java.io.File
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import kotlin.concurrent.thread
import kotlin.random.Random
import org.junit.Assert.assertEquals
import org.junit.Assume.assumeTrue

/** Photos the tests put in MediaStore, all under [FOLDER], and the device state they need (docs/INSTRUMENTED_TEST.md). */
object TestMedia {
    const val FOLDER = "Pictures/KeepSiftTest/"
    private val images = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)

    private val instrumentation get() = InstrumentationRegistry.getInstrumentation()
    val context: Context get() = instrumentation.targetContext

    fun shell(command: String): String =
        ParcelFileDescriptor.AutoCloseInputStream(instrumentation.uiAutomation.executeShellCommand(command)).use {
            it.readBytes().decodeToString()
        }

    /** [shift] moves one shape a little, as between two burst shots. */
    fun jpeg(seed: Int, takenAt: String? = null, shift: Int = 0): ByteArray {
        val random = Random(seed)
        fun color() = Color.rgb(80 + random.nextInt(176), 80 + random.nextInt(176), 80 + random.nextInt(176))
        val bitmap = Bitmap.createBitmap(640, 480, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        canvas.drawPaint(Paint().apply { shader = LinearGradient(0f, 0f, 0f, 480f, color(), color(), Shader.TileMode.CLAMP) })
        repeat(8) { i ->
            val x = random.nextInt(640).toFloat() + if (i == 0) shift else 0
            val y = random.nextInt(480).toFloat()
            val rx = 30f + random.nextInt(120)
            val ry = 30f + random.nextInt(100)
            canvas.drawOval(RectF(x - rx, y - ry, x + rx, y + ry), Paint().apply { this.color = color() })
        }
        val file = File.createTempFile("photo", ".jpg", context.cacheDir)
        try {
            file.outputStream().use { bitmap.compress(Bitmap.CompressFormat.JPEG, 90, it) }
            if (takenAt != null) {
                ExifInterface(file.path).apply {
                    setAttribute(ExifInterface.TAG_DATETIME_ORIGINAL, takenAt)
                    // Without an offset MediaStore ignores a time far from the file's own date.
                    setAttribute(ExifInterface.TAG_OFFSET_TIME_ORIGINAL, "+00:00")
                    saveAttributes()
                }
            }
            return file.readBytes()
        } finally {
            file.delete()
            bitmap.recycle()
        }
    }

    /**
     * A grainy gradient, like a camera photo, saved at [quality] so a compression level can shrink it; [exif]
     * tags are written into the file as given.
     */
    fun noisyJpeg(
        width: Int,
        height: Int,
        seed: Int = 1,
        quality: Int = 100,
        exif: Map<String, String> = emptyMap(),
        colorSpace: ColorSpace = ColorSpace.get(ColorSpace.Named.SRGB),
    ): ByteArray {
        val random = Random(seed)
        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888, false, colorSpace)
        val row = IntArray(width)
        for (y in 0 until height) {
            for (x in 0 until width) {
                val base = 60 + 120 * x / width
                fun channel(offset: Int) = (base + offset + random.nextInt(-24, 25)).coerceIn(0, 255)
                row[x] = Color.rgb(channel(0), channel(30 * y / height), channel(-20))
            }
            bitmap.setPixels(row, 0, width, 0, y, width, 1)
        }
        val file = File.createTempFile("photo", ".jpg", context.cacheDir)
        try {
            file.outputStream().use { bitmap.compress(Bitmap.CompressFormat.JPEG, quality, it) }
            if (exif.isNotEmpty()) {
                ExifInterface(file.path).apply {
                    exif.forEach(::setAttribute)
                    saveAttributes()
                }
            }
            return file.readBytes()
        } finally {
            file.delete()
            bitmap.recycle()
        }
    }

    /** Owned by this app, so readable without any permission. */
    fun appPhoto(name: String, bytes: ByteArray, mime: String = "image/jpeg"): Long {
        val resolver = context.contentResolver
        val values = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, name)
            put(MediaStore.MediaColumns.MIME_TYPE, mime)
            put(MediaStore.MediaColumns.RELATIVE_PATH, FOLDER)
            put(MediaStore.MediaColumns.IS_PENDING, 1)
        }
        val uri = checkNotNull(resolver.insert(images, values))
        checkNotNull(resolver.openOutputStream(uri)).use { it.write(bytes) }
        resolver.update(uri, ContentValues().apply { put(MediaStore.MediaColumns.IS_PENDING, 0) }, null, null)
        return ContentUris.parseId(uri)
    }

    /** Written by the shell, which owns it: the app reads it only with photo access. */
    fun shellPhoto(name: String, bytes: ByteArray): Long {
        shell("mkdir -p /sdcard/$FOLDER")
        val (output, input) = instrumentation.uiAutomation.executeShellCommandRw("tee /sdcard/$FOLDER$name")
        // tee echoes what it writes, so its output is drained while the input is written.
        val drain = thread { ParcelFileDescriptor.AutoCloseInputStream(output).use { it.readBytes() } }
        ParcelFileDescriptor.AutoCloseOutputStream(input).use { it.write(bytes) }
        drain.join()
        // A file the shell writes gets an empty row until it is scanned; one scan request can be lost on a cold emulator, so each poll sends it again.
        var lastBroadcast = 0L
        return waitFor("$name to reach MediaStore", timeoutMs = 90_000) {
            // Scan requests every poll pile up on a slow emulator; a few seconds apart is enough.
            if (System.currentTimeMillis() - lastBroadcast > 4_000) {
                // The broadcast is ignored on Android 11; the public scanner API reaches MediaProvider on every level.
                MediaScannerConnection.scanFile(context, arrayOf("${Environment.getExternalStorageDirectory().path}/$FOLDER$name"), null, null)
                lastBroadcast = System.currentTimeMillis()
            }
            val row = shell(
                "content query --uri content://media/external/images/media --projection _id:_size:width " +
                    "--where _display_name='$name'",
            )
            Regex("_id=(\\d+), _size=(\\d+), width=(\\d+)").find(row)?.destructured
                ?.takeIf { (_, size, width) -> size.toLong() == bytes.size.toLong() && width.toInt() > 0 }
                ?.let { (id) -> id.toLong() }
        }
    }

    // Trashed copies stay in the folder under a .trashed- name, so they go too.
    fun clear() {
        shell("rm -rf /sdcard/$FOLDER")
    }

    /** Photo access goes while the permission stays granted, which would kill the process if revoked. */
    fun denyPhotoOp() = setPhotoOp("ignore")

    // "default" leaves a uid mode of "ignore" in place.
    fun resetPhotoOp() = setPhotoOp("allow")

    // Per uid: the permission resets a per-package mode at once.
    private fun setPhotoOp(mode: String) {
        val op = if (Build.VERSION.SDK_INT >= 33) "READ_MEDIA_IMAGES" else "READ_EXTERNAL_STORAGE"
        shell("appops set --uid ${context.packageName} $op $mode")
    }

    @Suppress("DEPRECATION")
    fun awaitScanServiceStopped() = waitFor("the scan service to stop") {
        context.getSystemService(ActivityManager::class.java).getRunningServices(Int.MAX_VALUE)
            .none { it.service.className == ScanService::class.java.name }
            .takeIf { it }
    }

    fun scan(mode: ScanMode = ScanMode.STANDARD): ScanEvent {
        val scanner = Scanner.get(context)
        val ended = CountDownLatch(1)
        var end: ScanEvent? = null
        val sink = object : EventChannel.EventSink {
            override fun success(event: Any?) {
                if (event !is ScanProgress) {
                    end = event as ScanEvent
                    ended.countDown()
                }
            }

            override fun error(errorCode: String?, errorMessage: String?, errorDetails: Any?) = Unit

            override fun endOfStream() = Unit
        }
        // Scanner is main-thread only.
        Handler(Looper.getMainLooper()).post {
            scanner.onListen(null, PigeonEventSink(sink))
            scanner.start(mode)
        }
        check(ended.await(2, TimeUnit.MINUTES)) { "scan did not end" }
        return checkNotNull(end)
    }

    /**
     * Skips the test unless photo access is [state]; fails instead when the host set that access for this
     * run and passed it as `-e access <state>`, so a run meant for it cannot pass by skipping.
     */
    fun requireAccess(state: MediaPermission) {
        val access = context.visualAccess()
        if (InstrumentationRegistry.getArguments().getString("access") == state.name.lowercase()) {
            assertEquals("photo access", state, access)
        } else {
            assumeTrue(access == state)
        }
    }

    fun <T : Any> waitFor(what: String, timeoutMs: Long = 15_000, read: () -> T?): T {
        val until = System.currentTimeMillis() + timeoutMs
        while (true) {
            read()?.let { return it }
            check(System.currentTimeMillis() < until) { "timed out waiting for $what" }
            Thread.sleep(200)
        }
    }
}
