package com.xocami.keepsift.core.index

import android.Manifest
import android.app.Application
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.MediaPermission
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

private const val IMAGES = Manifest.permission.READ_MEDIA_IMAGES
private const val VIDEO = Manifest.permission.READ_MEDIA_VIDEO
private const val SELECTED = Manifest.permission.READ_MEDIA_VISUAL_USER_SELECTED

@RunWith(RobolectricTestRunner::class)
class MediaAccessTest {
    private val app = ApplicationProvider.getApplicationContext<Application>()

    private fun grant(vararg permissions: String) = shadowOf(app).grantPermissions(*permissions)

    @Test
    @Config(sdk = [30])
    fun `Android 11 reads external storage`() {
        assertEquals(MediaPermission.DENIED, app.visualAccess())
        grant(Manifest.permission.READ_EXTERNAL_STORAGE)
        assertEquals(MediaPermission.GRANTED, app.visualAccess())
    }

    @Test
    @Config(sdk = [33])
    fun `Android 13 needs both images and video`() {
        grant(IMAGES)
        assertEquals(MediaPermission.DENIED, app.visualAccess())
        grant(VIDEO)
        assertEquals(MediaPermission.GRANTED, app.visualAccess())
    }

    @Test
    @Config(sdk = [34])
    fun `Android 14 picked photos only is limited`() {
        grant(SELECTED)
        assertEquals(MediaPermission.LIMITED, app.visualAccess())
        grant(IMAGES, VIDEO)
        assertEquals(MediaPermission.GRANTED, app.visualAccess())
    }
}
