package com.xocami.spacesense

import android.Manifest
import android.app.Activity
import android.app.PendingIntent
import android.content.ContentResolver
import android.content.ContentUris
import android.content.ContentValues
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.SystemClock
import android.provider.MediaStore
import android.text.InputType
import android.util.Log
import android.widget.Button
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import java.io.ByteArrayOutputStream
import java.io.File
import java.time.Instant
import java.time.LocalDateTime
import kotlin.concurrent.thread

// Debug-only probe of the system trash (docs/TRASH_DEVICE_TEST.md).
class TrashProbeActivity : Activity() {
    private val permission = if (Build.VERSION.SDK_INT >= 33) {
        Manifest.permission.READ_MEDIA_IMAGES
    } else {
        Manifest.permission.READ_EXTERNAL_STORAGE
    }
    private val folder = "${Environment.DIRECTORY_PICTURES}/SpaceSenseTrashTest/"
    // Android 17 moves trashed files, and their RELATIVE_PATH, under .trash-storage.
    private val trashFolder = ".trash-storage/$folder"
    private val images = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
    private lateinit var count: EditText
    private lateinit var output: TextView
    private val buttons = mutableListOf<Button>()
    private var pending = ""
    private var launchedAt = 0L

    private class Item(val uri: Uri, val trashed: Boolean)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            fitsSystemWindows = true
            setPadding(32, 32, 32, 32)
        }
        count = EditText(this).apply {
            inputType = InputType.TYPE_CLASS_NUMBER
            setText("3")
            hint = "Batch size"
        }
        column.addView(count)
        button(column, "Seed N images") { seed(it) }
        button(column, "Trash N") { n ->
            request("trash", n, { !it.trashed }) { MediaStore.createTrashRequest(contentResolver, it, true) }
        }
        button(column, "Restore N") { n ->
            request("restore", n, { it.trashed }) { MediaStore.createTrashRequest(contentResolver, it, false) }
        }
        button(column, "Delete N permanently") { n ->
            request("delete", n, { true }) { MediaStore.createDeleteRequest(contentResolver, it) }
        }
        button(column, "Count") { log("count: ${state()}") }
        button(column, "List trash") { listTrash() }
        output = TextView(this).apply { setTextIsSelectable(true) }
        column.addView(output)
        setContentView(ScrollView(this).apply { addView(column) })

        // Needed to see seeded images again after a reinstall drops ownership.
        val wanted = if (Build.VERSION.SDK_INT >= 33) {
            arrayOf(permission, Manifest.permission.READ_MEDIA_VIDEO)
        } else {
            arrayOf(permission)
        }
        requestPermissions(wanted, 0)
        log("${Build.MANUFACTURER} ${Build.MODEL}, Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
        log("count: ${state()}")
    }

    private fun button(parent: LinearLayout, label: String, action: (Int) -> Unit) {
        val button = Button(this).apply {
            text = label
            setOnClickListener {
                val n = count.text.toString().toIntOrNull() ?: 0
                if (n > 0) action(n) else log("batch size must be above 0")
            }
        }
        buttons += button
        parent.addView(button)
    }

    private fun seed(n: Int) {
        buttons.forEach { it.isEnabled = false }
        log("seeding $n...")
        thread {
            val bytes = ByteArrayOutputStream().also {
                Bitmap.createBitmap(64, 64, Bitmap.Config.ARGB_8888)
                    .apply { eraseColor(Color.MAGENTA) }
                    .compress(Bitmap.CompressFormat.JPEG, 80, it)
            }.toByteArray()
            val stamp = System.currentTimeMillis()
            var done = 0
            val error = runCatching {
                repeat(n) { i ->
                    val values = ContentValues().apply {
                        put(MediaStore.MediaColumns.DISPLAY_NAME, "probe_${stamp}_$i.jpg")
                        put(MediaStore.MediaColumns.MIME_TYPE, "image/jpeg")
                        put(MediaStore.MediaColumns.RELATIVE_PATH, folder)
                    }
                    val uri = checkNotNull(contentResolver.insert(images, values))
                    checkNotNull(contentResolver.openOutputStream(uri)).use { it.write(bytes) }
                    done++
                }
            }.exceptionOrNull()
            runOnUiThread {
                buttons.forEach { it.isEnabled = true }
                log("seeded $done${error?.let { ", failed: $it" } ?: ""}; ${state()}")
            }
        }
    }

    // Only ever returns images inside the probe folder, so real photos stay untouched.
    private fun items(): List<Item> {
        val args = Bundle().apply {
            putString(
                ContentResolver.QUERY_ARG_SQL_SELECTION,
                "${MediaStore.MediaColumns.RELATIVE_PATH} IN (?, ?) AND ${MediaStore.MediaColumns.DISPLAY_NAME} GLOB ?",
            )
            putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, arrayOf(folder, trashFolder, "probe_*"))
            putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
        }
        val columns = arrayOf(MediaStore.MediaColumns._ID, MediaStore.MediaColumns.IS_TRASHED)
        return buildList {
            contentResolver.query(images, columns, args, null)?.use {
                while (it.moveToNext()) {
                    add(Item(ContentUris.withAppendedId(images, it.getLong(0)), it.getInt(1) == 1))
                }
            }
        }
    }

    // Read-only and covers the whole system trash. Names are logged for probe images only.
    private fun listTrash() {
        val args = Bundle().apply {
            putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_ONLY)
        }
        val columns = arrayOf(
            MediaStore.MediaColumns.OWNER_PACKAGE_NAME,
            MediaStore.MediaColumns.RELATIVE_PATH,
            MediaStore.MediaColumns.DATE_EXPIRES,
            MediaStore.MediaColumns.MIME_TYPE,
            MediaStore.MediaColumns.DISPLAY_NAME,
            MediaStore.MediaColumns._ID,
            MediaStore.MediaColumns.SIZE,
        )
        var total = 0
        try {
            checkNotNull(contentResolver.query(MediaStore.Files.getContentUri(MediaStore.VOLUME_EXTERNAL), columns, args, null)).use {
                while (it.moveToNext()) {
                    total++
                    val expires = if (it.isNull(2)) "none" else Instant.ofEpochSecond(it.getLong(2)).toString()
                    val name = it.getString(4)?.takeIf { n -> n.startsWith("probe_") } ?: "(hidden)"
                    log("trashed id=${it.getLong(5)} size=${it.getLong(6)} owner=${it.getString(0)} path=${it.getString(1)} expires=$expires type=${it.getString(3)} name=$name")
                }
            }
            log("trash list: $total items; ${state()}")
        } catch (e: Exception) {
            log("trash list threw $e")
        }
    }

    private fun state(): String {
        val all = items()
        val trashed = all.count { it.trashed }
        val granted = checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
        val video = Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.READ_MEDIA_VIDEO) == PackageManager.PERMISSION_GRANTED
        return "normal=${all.size - trashed} trashed=$trashed permission=$granted video=$video"
    }

    private fun request(name: String, n: Int, eligible: (Item) -> Boolean, create: (List<Uri>) -> PendingIntent) {
        val uris = items().filter(eligible).take(n).map { it.uri }
        if (uris.isEmpty()) return log("$name: nothing to do; ${state()}")
        pending = "$name asked=$n sent=${uris.size}"
        log("$pending before: ${state()}")
        try {
            launchedAt = SystemClock.elapsedRealtime()
            startIntentSenderForResult(create(uris).intentSender, 1, null, 0, 0, 0)
        } catch (e: Exception) {
            log("$pending threw $e")
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        val result = when (resultCode) {
            RESULT_OK -> "OK"
            RESULT_CANCELED -> "CANCELED"
            else -> resultCode.toString()
        }
        val ms = SystemClock.elapsedRealtime() - launchedAt
        log("$pending result=$result after ${ms}ms; ${state()}")
    }

    private fun log(message: String) {
        val line = "${LocalDateTime.now()} $message"
        Log.i("TrashProbe", line)
        File(getExternalFilesDir(null), "trash_probe.log").appendText("$line\n")
        if (::output.isInitialized) output.text = "$line\n${output.text}"
    }
}
