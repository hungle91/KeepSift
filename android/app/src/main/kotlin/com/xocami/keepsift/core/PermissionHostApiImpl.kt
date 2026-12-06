package com.xocami.keepsift.core

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import kotlinx.coroutines.CompletableDeferred

class PermissionHostApiImpl(private val activity: Activity) : PermissionHostApi {
    private val prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
    private var pending: CompletableDeferred<NotificationPermission>? = null
    private var pendingMedia: CompletableDeferred<MediaPermission>? = null

    private fun granted(permission: String) = activity.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    private fun mediaPermissions(): Array<String> = when {
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE -> arrayOf(
            Manifest.permission.READ_MEDIA_IMAGES,
            Manifest.permission.READ_MEDIA_VIDEO,
            Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED,
        )
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU -> arrayOf(
            Manifest.permission.READ_MEDIA_IMAGES,
            Manifest.permission.READ_MEDIA_VIDEO,
        )
        else -> arrayOf(Manifest.permission.READ_EXTERNAL_STORAGE)
    }

    override fun mediaPermission(): MediaPermission {
        val all = mediaPermissions()
        val full = if (all.size == 3) all.take(2) else all.toList()
        return when {
            full.all(::granted) -> MediaPermission.GRANTED
            all.size == 3 && granted(all[2]) -> MediaPermission.LIMITED
            else -> MediaPermission.DENIED
        }
    }

    override suspend fun requestMediaPermission(): MediaPermission {
        val state = mediaPermission()
        if (state == MediaPermission.GRANTED || pendingMedia != null) return state
        val result = CompletableDeferred<MediaPermission>()
        pendingMedia = result
        activity.requestPermissions(mediaPermissions(), MEDIA_REQUEST_CODE)
        return result.await()
    }

    override fun notificationPermission(): NotificationPermission = when {
        Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU -> NotificationPermission.NOT_REQUIRED
        activity.checkSelfPermission(PERMISSION) == PackageManager.PERMISSION_GRANTED -> NotificationPermission.GRANTED
        // The system stops showing its dialog after two refusals; before the first ask, rationale is false too.
        prefs.getBoolean(ASKED, false) && !activity.shouldShowRequestPermissionRationale(PERMISSION) ->
            NotificationPermission.PERMANENTLY_DENIED
        else -> NotificationPermission.DENIED
    }

    override suspend fun requestNotificationPermission(): NotificationPermission {
        val state = notificationPermission()
        if (state != NotificationPermission.DENIED || pending != null) return state
        val result = CompletableDeferred<NotificationPermission>()
        pending = result
        prefs.edit().putBoolean(ASKED, true).apply()
        activity.requestPermissions(arrayOf(PERMISSION), REQUEST_CODE)
        return result.await()
    }

    override fun openAppSettings() {
        val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", activity.packageName, null))
        activity.startActivity(intent)
    }

    fun onRequestPermissionsResult(requestCode: Int) {
        when (requestCode) {
            REQUEST_CODE -> {
                pending?.complete(notificationPermission())
                pending = null
            }
            MEDIA_REQUEST_CODE -> {
                pendingMedia?.complete(mediaPermission())
                pendingMedia = null
            }
        }
    }

    private companion object {
        const val PERMISSION = Manifest.permission.POST_NOTIFICATIONS
        const val REQUEST_CODE = 4301
        const val MEDIA_REQUEST_CODE = 4302
        const val PREFS = "permissions"
        const val ASKED = "notification_asked"
    }
}
