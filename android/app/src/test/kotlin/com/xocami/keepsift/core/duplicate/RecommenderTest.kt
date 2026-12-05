package com.xocami.keepsift.core.duplicate

import com.xocami.keepsift.core.db.GroupType
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.Assert.assertEquals
import org.junit.Test

class RecommenderTest {
    private fun member(
        id: Long,
        width: Int = 4000,
        height: Int = 3000,
        size: Long = 1000,
        sharpness: Double? = 100.0,
        dateTaken: Long? = 0,
        favorite: Boolean = false,
        path: String? = "DCIM/Camera/",
        bucket: String? = "Camera",
    ) = GroupMember(
        MediaEntry(
            mediaId = id,
            kind = MediaKind.IMAGE,
            size = size,
            width = width,
            height = height,
            dateTaken = dateTaken,
            dateModified = 0,
            bucket = bucket,
            relativePath = path,
            isFavorite = favorite,
            isScreenshot = false,
        ),
        sharpness,
    )

    private fun keep(type: GroupType, vararg members: GroupMember) = recommend(type, members.toList())

    @Test
    fun `a favorite is kept over a sharper, bigger photo`() {
        val r = keep(GroupType.SIMILAR, member(1, width = 8000, sharpness = 500.0, size = 9000), member(2, favorite = true, size = 1234))

        assertEquals(Recommendation(2, ReasonCode.FAVORITE, mapOf("count" to "2", "size" to "1234")), r)
    }

    @Test
    fun `the original in DCIM is kept over a copy elsewhere, with its bucket`() {
        val copy = member(1, width = 8000, size = 9000, path = "Download/", bucket = "Download")

        val r = keep(GroupType.SIMILAR, copy, member(2, bucket = "Camera"))

        assertEquals(2L, r.keepId)
        assertEquals(ReasonCode.ORIGINAL, r.reason)
        assertEquals("Camera", r.reasonParams["bucket"])
        assertEquals("DCIM", keep(GroupType.SIMILAR, copy, member(2, bucket = null)).reasonParams["bucket"])
    }

    @Test
    fun `resolution decides only when the best is at least 10 percent above the runner-up`() {
        val clear = keep(GroupType.SIMILAR, member(1, width = 1100, height = 1000, sharpness = 1.0), member(2, width = 1000, height = 1000, sharpness = 500.0))
        assertEquals(1L, clear.keepId)
        assertEquals(ReasonCode.HIGHEST_RESOLUTION, clear.reason)

        val close = keep(GroupType.SIMILAR, member(1, width = 1099, height = 1000, sharpness = 1.0), member(2, width = 1000, height = 1000, sharpness = 500.0))
        assertEquals(2L, close.keepId)
        assertEquals(ReasonCode.SHARPEST, close.reason)
    }

    @Test
    fun `the runner-up is the best value below the top, so tied tops still leave out a clearly worse photo`() {
        val r = keep(GroupType.SIMILAR, member(1, width = 1000), member(2, width = 1000, sharpness = 300.0), member(3, width = 800, sharpness = 900.0))

        assertEquals(2L, r.keepId)
        assertEquals(ReasonCode.HIGHEST_RESOLUTION, r.reason)
    }

    @Test
    fun `sharpness decides only above the 10 percent margin, otherwise the largest file is kept`() {
        assertEquals(ReasonCode.SHARPEST, keep(GroupType.SIMILAR, member(1, sharpness = 110.0), member(2, sharpness = 100.0)).reason)

        val close = keep(GroupType.SIMILAR, member(1, sharpness = 109.0), member(2, sharpness = 100.0, size = 2000))
        assertEquals(2L, close.keepId)
        assertEquals(ReasonCode.LARGEST, close.reason)
    }

    @Test
    fun `a photo without sharpness skips the sharpness step`() {
        val r = keep(GroupType.SIMILAR, member(1, sharpness = 900.0), member(2, sharpness = null, size = 2000))

        assertEquals(2L, r.keepId)
        assertEquals(ReasonCode.LARGEST, r.reason)
    }

    @Test
    fun `a photo with no width counts as zero pixels`() {
        assertEquals(2L, keep(GroupType.SIMILAR, member(1, width = 0, size = 9000), member(2)).keepId)
    }

    @Test
    fun `an exact group looks only at favorite, original and earliest`() {
        val r = keep(GroupType.EXACT, member(1, dateTaken = 5, width = 8000, size = 9000, sharpness = null), member(2, dateTaken = 1, sharpness = null))

        assertEquals(Recommendation(2, ReasonCode.EARLIEST, mapOf("count" to "2", "size" to "1000")), r)
        assertEquals(ReasonCode.ORIGINAL, keep(GroupType.EXACT, member(1, path = "Pictures/"), member(2)).reason)
    }

    @Test
    fun `a burst group carries its span in whole seconds, rounded up and at least one`() {
        fun seconds(vararg taken: Long) =
            keep(GroupType.BURST, *taken.mapIndexed { i, t -> member(i + 1L, dateTaken = t) }.toTypedArray()).reasonParams["seconds"]

        assertEquals("2", seconds(1000, 2500, 1200))
        assertEquals("1", seconds(7000, 7000))
        assertEquals("1500", seconds(0, 1_500_000))
        assertEquals(null, keep(GroupType.SIMILAR, member(1, dateTaken = 0), member(2, dateTaken = 9000)).reasonParams["seconds"])
    }

    @Test
    fun `the same members in any order give the same recommendation`() {
        val members = listOf(
            member(4, sharpness = 120.0, size = 3000, dateTaken = 9),
            member(2, sharpness = 125.0, size = 3000, dateTaken = 3),
            member(7, sharpness = 80.0, size = 3000, dateTaken = null),
            member(1, width = 3000, sharpness = 999.0, dateTaken = 3),
        )
        val expected = recommend(GroupType.BURST, members)

        for (seed in 1..20) assertEquals(expected, recommend(GroupType.BURST, members.shuffled(java.util.Random(seed.toLong()))))
        assertEquals(Recommendation(2, ReasonCode.HIGHEST_RESOLUTION, mapOf("count" to "4", "size" to "3000", "seconds" to "1")), expected)
    }

    @Test
    fun `when nothing differs the earliest taken is kept, undated after dated, then the smallest id`() {
        assertEquals(ReasonCode.EARLIEST, keep(GroupType.SIMILAR, member(1, dateTaken = 50), member(2, dateTaken = 10)).reason)
        assertEquals(2L, keep(GroupType.SIMILAR, member(1, dateTaken = 50), member(2, dateTaken = 10)).keepId)
        assertEquals(2L, keep(GroupType.SIMILAR, member(1, dateTaken = null), member(2, dateTaken = 90)).keepId)
        assertEquals(3L, keep(GroupType.SIMILAR, member(5), member(3), member(4)).keepId)
    }
}
