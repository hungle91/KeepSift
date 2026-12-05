package com.xocami.keepsift.core.index

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class ScreenshotTest {
    @Test
    fun screenshotFolder() {
        assertTrue(isScreenshot("Pictures/Screenshots/", "IMG_001.png"))
        assertTrue(isScreenshot("DCIM/Screenshots/", "a.jpg"))
    }

    @Test
    fun screenshotFileNameOutsideScreenshotFolder() {
        assertTrue(isScreenshot("DCIM/Camera/", "Screenshot_20260101-101010_Chrome.jpg"))
    }

    @Test
    fun cameraPhotoIsNotAScreenshot() {
        assertFalse(isScreenshot("DCIM/Camera/", "IMG_20260101_101010.jpg"))
    }

    @Test
    fun missingPathAndName() {
        assertFalse(isScreenshot(null, null))
    }
}
