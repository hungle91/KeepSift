package com.xocami.keepsift.core

import android.Manifest
import android.app.Activity
import android.app.Application
import androidx.test.core.app.ApplicationProvider
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

private const val IMAGES = Manifest.permission.READ_MEDIA_IMAGES
private const val VIDEO = Manifest.permission.READ_MEDIA_VIDEO
private const val SELECTED = Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED
private const val AUDIO = Manifest.permission.READ_MEDIA_AUDIO

@RunWith(RobolectricTestRunner::class)
class PermissionHostApiImplTest {
    private val app = ApplicationProvider.getApplicationContext<Application>()
    private val activity = Robolectric.buildActivity(Activity::class.java).setup().get()
    private val api = PermissionHostApiImpl(activity)

    private fun grant(vararg permissions: String) = shadowOf(app).grantPermissions(*permissions)

    private fun deny(vararg permissions: String) = shadowOf(app).denyPermissions(*permissions)

    private fun rationale(show: Boolean) =
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(IMAGES, show)

    @Test
    @Config(sdk = [34])
    fun `no rationale before any refusal is a plain denial`() {
        assertEquals(MediaPermission.DENIED, api.mediaPermission())
    }

    @Test
    @Config(sdk = [34])
    fun `rationale gone after a refusal means the dialog is gone`() {
        rationale(true)
        assertEquals(MediaPermission.DENIED, api.mediaPermission())
        rationale(false)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.mediaPermission())
        assertEquals(MediaPermission.PERMANENTLY_DENIED, PermissionHostApiImpl(activity).mediaPermission())
    }

    @Test
    @Config(sdk = [34])
    fun `limited access is never permanently denied`() {
        rationale(true)
        api.mediaPermission()
        rationale(false)
        grant(SELECTED)
        assertEquals(MediaPermission.LIMITED, api.mediaPermission())
    }

    @Test
    @Config(sdk = [34])
    fun `limited access needs settings once the dialog offers only the picker`() {
        grant(SELECTED)
        rationale(true)
        assertEquals(false, api.mediaNeedsSettings())
        rationale(false)
        assertEquals(MediaPermission.LIMITED, api.mediaPermission())
        assertEquals(true, api.mediaNeedsSettings())
    }

    @Test
    @Config(sdk = [34])
    fun `a first limited answer records the rationale`() {
        grant(SELECTED)
        rationale(true)
        api.mediaPermission()
        rationale(false)
        assertEquals(true, PermissionHostApiImpl(activity).mediaNeedsSettings())
    }

    @Test
    @Config(sdk = [34])
    fun `settings are needed only when the dialog is gone`() {
        assertEquals(false, api.mediaNeedsSettings())
        rationale(true)
        assertEquals(false, api.mediaNeedsSettings())
        rationale(false)
        assertEquals(true, api.mediaNeedsSettings())
        grant(IMAGES, VIDEO)
        assertEquals(false, api.mediaNeedsSettings())
    }

    @Test
    @Config(sdk = [34])
    fun `a refusal is remembered after a grant`() {
        rationale(true)
        api.mediaPermission()
        rationale(false)
        grant(IMAGES, VIDEO)
        assertEquals(MediaPermission.GRANTED, api.mediaPermission())
        deny(IMAGES, VIDEO)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.mediaPermission())
        rationale(true)
        assertEquals(MediaPermission.DENIED, api.mediaPermission())
    }

    @Test
    @Config(sdk = [30])
    fun `Android 11 asks the rationale of external storage`() {
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(Manifest.permission.READ_EXTERNAL_STORAGE, true)
        api.mediaPermission()
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(Manifest.permission.READ_EXTERNAL_STORAGE, false)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.mediaPermission())
    }

    private fun audioRationale(show: Boolean) =
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(AUDIO, show)

    @Test
    @Config(sdk = [34])
    fun `audio is permanently denied once its rationale is gone`() {
        assertEquals(MediaPermission.DENIED, api.audioPermission())
        audioRationale(true)
        assertEquals(MediaPermission.DENIED, api.audioPermission())
        audioRationale(false)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.audioPermission())
        grant(AUDIO)
        assertEquals(MediaPermission.GRANTED, api.audioPermission())
    }

    @Test
    @Config(sdk = [34])
    fun `an audio refusal leaves photo access alone`() {
        audioRationale(true)
        api.audioPermission()
        audioRationale(false)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.audioPermission())
        assertEquals(MediaPermission.DENIED, api.mediaPermission())
        assertEquals(false, api.mediaNeedsSettings())
    }

    @Test
    @Config(sdk = [30])
    fun `Android 11 grants audio with external storage`() {
        assertEquals(MediaPermission.DENIED, api.audioPermission())
        grant(Manifest.permission.READ_EXTERNAL_STORAGE)
        assertEquals(MediaPermission.GRANTED, api.audioPermission())
    }

    @Test
    @Config(sdk = [30])
    fun `Android 11 audio is permanently denied once the storage rationale is gone`() {
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(Manifest.permission.READ_EXTERNAL_STORAGE, true)
        assertEquals(MediaPermission.DENIED, api.audioPermission())
        shadowOf(app.packageManager).setShouldShowRequestPermissionRationale(Manifest.permission.READ_EXTERNAL_STORAGE, false)
        assertEquals(MediaPermission.PERMANENTLY_DENIED, api.audioPermission())
    }
}
