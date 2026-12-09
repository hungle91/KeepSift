package com.xocami.keepsift.core

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import com.xocami.keepsift.core.index.audioPermissionName
import com.xocami.keepsift.core.index.hasAudioAccess
import com.xocami.keepsift.core.index.visualAccess
import com.xocami.keepsift.core.index.visualPermissions
import kotlinx.coroutines.CompletableDeferred

class PermissionHostApiImpl(private val activity: Activity) : PermissionHostApi {
    private val prefs = activity.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
    private var pending: CompletableDeferred<NotificationPermission>? = null
    private var pendingMedia: CompletableDeferred<MediaPermission>? = null
    private var pendingAudio: CompletableDeferred<MediaPermission>? = null
    private var pendingLocation: CompletableDeferred<MediaPermission>? = null

    override fun mediaPermission(): MediaPermission {
        val state = activity.visualAccess()
        if (state == MediaPermission.GRANTED) return state
        // Limited access reads it too, to record the rationale its first answer shows.
        val gone = mediaDialogGone()
        return if (state == MediaPermission.DENIED && gone) MediaPermission.PERMANENTLY_DENIED else state
    }

    override fun mediaNeedsSettings(): Boolean =
        activity.visualAccess() != MediaPermission.GRANTED && mediaDialogGone()

    // The system asks for a rationale from the first refusal, or the first limited answer, until the last, after
    // which its dialog is gone, or with limited access offers only the photo picker.
    // A dismissed first dialog leaves no rationale either, so only a rationale seen before means the dialog is gone.
    // The flag outlives a later grant: a dialog that may still show is better answered by settings than not at all.
    private fun mediaDialogGone() = dialogGone(visualPermissions().first(), MEDIA_REFUSED)

    private fun dialogGone(permission: String, refusedKey: String): Boolean {
        if (activity.shouldShowRequestPermissionRationale(permission)) {
            prefs.edit().putBoolean(refusedKey, true).apply()
            return false
        }
        return prefs.getBoolean(refusedKey, false)
    }

    override suspend fun requestMediaPermission(): MediaPermission {
        val state = mediaPermission()
        if (state == MediaPermission.GRANTED || pendingMedia != null) return state
        val result = CompletableDeferred<MediaPermission>()
        pendingMedia = result
        activity.requestPermissions(visualPermissions(), MEDIA_REQUEST_CODE)
        return result.await()
    }

    override fun audioPermission(): MediaPermission = when {
        activity.hasAudioAccess() -> MediaPermission.GRANTED
        dialogGone(audioPermissionName(), AUDIO_REFUSED) -> MediaPermission.PERMANENTLY_DENIED
        else -> MediaPermission.DENIED
    }

    override suspend fun requestAudioPermission(): MediaPermission {
        val state = audioPermission()
        if (state != MediaPermission.DENIED || pendingAudio != null) return state
        val result = CompletableDeferred<MediaPermission>()
        pendingAudio = result
        activity.requestPermissions(arrayOf(audioPermissionName()), AUDIO_REQUEST_CODE)
        return result.await()
    }

    override fun mediaLocationPermission(): MediaPermission = when {
        activity.checkSelfPermission(LOCATION) == PackageManager.PERMISSION_GRANTED -> MediaPermission.GRANTED
        dialogGone(LOCATION, LOCATION_REFUSED) -> MediaPermission.PERMANENTLY_DENIED
        else -> MediaPermission.DENIED
    }

    override suspend fun requestMediaLocationPermission(): MediaPermission {
        val state = mediaLocationPermission()
        if (state != MediaPermission.DENIED || pendingLocation != null) return state
        val result = CompletableDeferred<MediaPermission>()
        pendingLocation = result
        activity.requestPermissions(arrayOf(LOCATION), LOCATION_REQUEST_CODE)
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
            AUDIO_REQUEST_CODE -> {
                pendingAudio?.complete(audioPermission())
                pendingAudio = null
            }
            LOCATION_REQUEST_CODE -> {
                pendingLocation?.complete(mediaLocationPermission())
                pendingLocation = null
            }
        }
    }

    private companion object {
        const val PERMISSION = Manifest.permission.POST_NOTIFICATIONS
        const val REQUEST_CODE = 4301
        const val MEDIA_REQUEST_CODE = 4302
        const val AUDIO_REQUEST_CODE = 4303
        const val LOCATION_REQUEST_CODE = 4304
        const val LOCATION = Manifest.permission.ACCESS_MEDIA_LOCATION
        const val LOCATION_REFUSED = "location_refused"
        const val PREFS = "permissions"
        const val ASKED = "notification_asked"
        const val MEDIA_REFUSED = "media_refused"
        const val AUDIO_REFUSED = "audio_refused"
    }
}
