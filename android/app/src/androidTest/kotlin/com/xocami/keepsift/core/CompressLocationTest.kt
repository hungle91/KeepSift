package com.xocami.keepsift.core

import android.Manifest
import android.content.pm.PackageManager
import android.media.ExifInterface
import android.os.CancellationSignal
import android.provider.MediaStore
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import com.xocami.keepsift.core.TestMedia.noisyJpeg
import com.xocami.keepsift.core.TestMedia.shellPhoto
import com.xocami.keepsift.core.compress.CompressEngine
import com.xocami.keepsift.core.index.uriOf
import org.junit.After
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assume.assumeTrue
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith

/**
 * The location of a photo the app does not own reaches its copy only with `ACCESS_MEDIA_LOCATION` (§5.5, §9).
 * Granting and revoking it is left to the host, as revoking kills the app: the run that grants it passes
 * `-e location granted` (docs/INSTRUMENTED_TEST.md).
 */
@RunWith(AndroidJUnit4::class)
class CompressLocationTest {
    private val context = TestMedia.context
    private val engine = CompressEngine(context)
    private val gps = mapOf(
        ExifInterface.TAG_GPS_LATITUDE to "21/1,1/1,30/1",
        ExifInterface.TAG_GPS_LATITUDE_REF to "N",
        ExifInterface.TAG_GPS_LONGITUDE to "105/1,51/1,0/1",
        ExifInterface.TAG_GPS_LONGITUDE_REF to "E",
    )

    @Before
    fun setUp() {
        TestMedia.requireAccess(MediaPermission.GRANTED)
        TestMedia.clear()
    }

    @After
    fun tearDown() {
        CompressTest.removeCopies(context.contentResolver)
        TestMedia.clear()
    }

    @Test
    fun withoutLocationAccessTheCopyHasNoLocation() {
        requireLocation(granted = false)

        val copy = compressShellPhoto()

        assertFalse(copy.getLatLong(FloatArray(2)))
    }

    @Test
    fun withLocationAccessTheCopyKeepsTheLocation() {
        requireLocation(granted = true)

        val copy = compressShellPhoto()

        val latLong = FloatArray(2)
        assertEquals(true, copy.getLatLong(latLong))
        assertArrayEquals(floatArrayOf(21.025f, 105.85f), latLong, 0.001f)
    }

    private fun compressShellPhoto(): ExifInterface {
        val original = shellPhoto("located.jpg", noisyJpeg(1600, 1200, exif = gps))
        val pair = engine.run(listOf(original), CompressLevel.MAX, CancellationSignal()) { _, _ -> }.pairs.single()
        // The copy is the app's own, so MediaStore never hides its location.
        return checkNotNull(context.contentResolver.openInputStream(uriOf(pair.copyId))).use { ExifInterface(it) }
    }

    private fun requireLocation(granted: Boolean) {
        val actual = context.checkSelfPermission(Manifest.permission.ACCESS_MEDIA_LOCATION) == PackageManager.PERMISSION_GRANTED
        if (InstrumentationRegistry.getArguments().getString("location") == "granted") {
            assumeTrue(granted)
            assertEquals("media location access", true, actual)
        } else {
            assumeTrue(actual == granted)
        }
    }
}
