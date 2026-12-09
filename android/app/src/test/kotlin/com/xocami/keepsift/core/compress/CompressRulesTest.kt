package com.xocami.keepsift.core.compress

import android.media.ExifInterface
import com.xocami.keepsift.core.CompressLevel
import com.xocami.keepsift.core.CompressedPair
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

// Robolectric gives ExifInterface its real constants; needs Java 21 from SDK 36 on, CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class CompressRulesTest {
    @Test
    fun `safe keeps the resolution, balanced and max cap the long edge at 3072 and 2048`() {
        assertEquals(Dimensions(4000, 3000), targetSize(4000, 3000, CompressLevel.SAFE))
        assertEquals(Dimensions(3072, 2304), targetSize(4000, 3000, CompressLevel.BALANCED))
        assertEquals(Dimensions(2048, 1536), targetSize(4000, 3000, CompressLevel.MAX))
        assertEquals(Dimensions(2304, 3072), targetSize(3000, 4000, CompressLevel.BALANCED))
    }

    @Test
    fun `a photo is never scaled up`() {
        assertEquals(Dimensions(2000, 1500), targetSize(2000, 1500, CompressLevel.BALANCED))
        assertEquals(Dimensions(1600, 1200), targetSize(1600, 1200, CompressLevel.MAX))
    }

    @Test
    fun `every level brings a photo over 50 MP down to at most 50 MP`() {
        // 12000 × 16000 = 192 MP; √(50/192) ≈ 0.5103.
        assertEquals(Dimensions(6123, 8164), targetSize(12000, 16000, CompressLevel.SAFE))
        assertEquals(Dimensions(2304, 3072), targetSize(12000, 16000, CompressLevel.BALANCED))
    }

    @Test
    fun `quality is 90, 85 and 75`() {
        assertEquals(listOf(90, 85, 75), CompressLevel.entries.map(::quality))
    }

    @Test
    fun `a copy over 90 percent of its original is no gain`() {
        assertTrue(hasGain(originalBytes = 1000, copyBytes = 900))
        assertFalse(hasGain(originalBytes = 1000, copyBytes = 901))
        assertFalse(hasGain(originalBytes = 1000, copyBytes = 1200))
    }

    @Test
    fun `samples are at most five photos spread evenly by size`() {
        val sizes = (1L..10L).shuffled(java.util.Random(1)).associateWith { id -> id * 100 }
        assertEquals(listOf(1L, 3L, 6L, 8L, 10L), samples(sizes))
        assertEquals(listOf(4L, 7L), samples(mapOf(7L to 700L, 4L to 400L)))
    }

    @Test
    fun `the estimate scales the selection by what the samples saved, a sample with no gain saving nothing`() {
        assertEquals(500, estimateAfter(1000, listOf(Sample(100, 50), Sample(300, 150))))
        assertEquals(750, estimateAfter(1000, listOf(Sample(100, 95), Sample(100, 50))))
    }

    @Test
    fun `the copy gets every tag but orientation, pixel size, thumbnail, XMP and the maker note`() {
        val kept = listOf(
            ExifInterface.TAG_DATETIME_ORIGINAL,
            ExifInterface.TAG_OFFSET_TIME_ORIGINAL,
            ExifInterface.TAG_DATETIME,
            ExifInterface.TAG_MAKE,
            ExifInterface.TAG_MODEL,
            ExifInterface.TAG_EXPOSURE_TIME,
            ExifInterface.TAG_F_NUMBER,
            ExifInterface.TAG_GPS_LATITUDE,
            ExifInterface.TAG_GPS_LONGITUDE,
        )
        val dropped = listOf(
            ExifInterface.TAG_ORIENTATION,
            ExifInterface.TAG_IMAGE_WIDTH,
            ExifInterface.TAG_IMAGE_LENGTH,
            ExifInterface.TAG_PIXEL_X_DIMENSION,
            ExifInterface.TAG_PIXEL_Y_DIMENSION,
            ExifInterface.TAG_THUMBNAIL_IMAGE_LENGTH,
            ExifInterface.TAG_JPEG_INTERCHANGE_FORMAT,
            ExifInterface.TAG_XMP,
            ExifInterface.TAG_MAKER_NOTE,
        )
        assertTrue(COPIED_EXIF_TAGS.containsAll(kept))
        assertTrue(dropped.none(COPIED_EXIF_TAGS::contains))
    }

    @Test
    fun `a motion photo is told by its XMP`() {
        assertTrue(isMotionPhoto("""<rdf:Description GCamera:MotionPhoto="1" GCamera:MotionPhotoVersion="1"/>"""))
        assertTrue(isMotionPhoto("""<rdf:Description GCamera:MicroVideo="1"/>"""))
        assertTrue(isMotionPhoto("""<Camera:MotionPhoto>1</Camera:MotionPhoto>"""))
        assertFalse(isMotionPhoto("""<rdf:Description GCamera:MotionPhoto="0"/>"""))
        assertFalse(isMotionPhoto("""<rdf:Description xmp:CreatorTool="Camera"/>"""))
        assertFalse(isMotionPhoto(null))
    }

    @Test
    fun `an original is trashed only while both halves of its pair are as the run left them`() {
        val pair = CompressedPair(originalId = 1, originalSize = 4_000, originalDateModified = 100, copyId = 2, copySize = 1_500, copyDateModified = 200)
        val seen = mapOf(1L to Seen(4_000, 100), 2L to Seen(1_500, 200))

        assertEquals(listOf(1L), originalsStillPaired(listOf(pair), seen))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen - 2L))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen - 1L))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen + (2L to Seen(1_400, 200))))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen + (2L to Seen(1_500, 300))))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen + (1L to Seen(4_100, 100))))
        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), seen + (1L to Seen(4_000, 101))))
    }

    @Test
    fun `a copy MediaStore did not give back has no date to check, so its original stays`() {
        val pair = CompressedPair(1, 4_000, 100, 2, 1_500, 0)

        assertEquals(emptyList<Long>(), originalsStillPaired(listOf(pair), mapOf(1L to Seen(4_000, 100), 2L to Seen(1_500, 0))))
    }
}
