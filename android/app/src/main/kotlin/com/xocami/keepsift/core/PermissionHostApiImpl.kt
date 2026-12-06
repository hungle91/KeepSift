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
        if (requestCode != REQUEST_CODE) return
        pending?.complete(notificationPermission())
        pending = null
    }

    private companion object {
        const val PERMISSION = Manifest.permission.POST_NOTIFICATIONS
        const val REQUEST_CODE = 4301
        const val PREFS = "permissions"
        const val ASKED = "notification_asked"
    }
}
