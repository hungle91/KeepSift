package com.xocami.keepsift.core.duplicate

import org.junit.Assert.assertEquals
import org.junit.Test

class SimilarGroupsTest {
    // dhash with the lowest [n] bits set, so hamming(photo(a), photo(b)) is easy to read.
    private fun bits(n: Int) = if (n == 0) 0L else -1L ushr (64 - n)

    private fun photo(id: Long, flipped: Int = 0, width: Int = 4000, height: Int = 3000, dhash: Long = bits(flipped)) =
        SimilarPhoto(id, dhash, width, height, dateTaken = id * 1000)

    private fun groupsOf(vararg pairs: Pair<SimilarPhoto, SimilarPhoto>) = similarGroups(pairs.toList())

    @Test
    fun `photos within T form a group`() {
        val a = photo(1)
        val b = photo(2, flipped = 6)

        assertEquals(listOf(listOf(1L, 2L)), groupsOf(a to b))
    }

    @Test
    fun `photos past T do not`() {
        assertEquals(emptyList<List<Long>>(), groupsOf(photo(1) to photo(2, flipped = 7)))
    }

    @Test
    fun `a lower T leaves out a pair the default groups`() {
        val pair = photo(1) to photo(2, flipped = 5)

        assertEquals(listOf(listOf(1L, 2L)), similarGroups(listOf(pair)))
        assertEquals(emptyList<List<Long>>(), similarGroups(listOf(pair), maxHamming = 4))
    }

    @Test
    fun `a lower T also lowers the group diameter to 2T`() {
        // Neighbours are 4 apart, which T = 4 allows; photos 1 and 4 are 12 apart, past 2T = 8.
        val chain = (1..4).map { photo(it.toLong(), flipped = (it - 1) * 4) }

        assertEquals(listOf(listOf(1L, 2L, 3L, 4L)), similarGroups(chain.zipWithNext()))
        assertEquals(listOf(listOf(1L, 2L, 3L)), similarGroups(chain.zipWithNext(), maxHamming = 4))
    }

    @Test
    fun `portrait and landscape never group`() {
        assertEquals(emptyList<List<Long>>(), groupsOf(photo(1) to photo(2, width = 3000, height = 4000)))
    }

    @Test
    fun `a square photo groups only with a square one`() {
        val square = photo(1, width = 3000, height = 3000)

        assertEquals(emptyList<List<Long>>(), groupsOf(square to photo(2, width = 3001, height = 3000)))
        assertEquals(listOf(listOf(1L, 3L)), groupsOf(square to photo(3, width = 2000, height = 2000)))
    }

    @Test
    fun `aspect ratios more than 10 percent apart do not group`() {
        val fourByThree = photo(1, width = 4000, height = 3000)

        assertEquals(emptyList<List<Long>>(), groupsOf(fourByThree to photo(2, width = 3000, height = 2000)))
        assertEquals(listOf(listOf(1L, 3L)), groupsOf(fourByThree to photo(3, width = 4000, height = 2800)))
    }

    @Test
    fun `a photo in between cannot bring 4 by 3 and 3 by 2 into one group`() {
        // 1.40 is within 10 percent of both 1.33 and 1.5, which are 12.5 percent apart.
        val fourByThree = photo(1, width = 4000, height = 3000)
        val between = photo(2, width = 4200, height = 3000)
        val threeByTwo = photo(3, width = 4500, height = 3000)

        assertEquals(listOf(listOf(1L, 2L)), groupsOf(fourByThree to between, between to threeByTwo))
    }

    @Test
    fun `a chain of slowly changing photos is cut where it outgrows 2T`() {
        // Each photo flips 4 more bits than the last: neighbours are 4 apart, photo 1 and photo 5 are 16.
        val chain = (1..5).map { photo(it.toLong(), flipped = (it - 1) * 4) }

        assertEquals(listOf(listOf(1L, 2L, 3L, 4L)), similarGroups(chain.zipWithNext()))
    }

    @Test
    fun `no group grows past 30 photos`() {
        val burst = (1L..45L).map { photo(it) }

        val groups = similarGroups(burst.zipWithNext())

        assertEquals(listOf(30, 15), groups.map { it.size })
    }

    @Test
    fun `the closest pairs join first whatever order they come in`() {
        // 1–2 and 2–3 are 6 apart, 3–4 is 1, and 1–4 is 13. Joined in list order 2 would pull in 3 and
        // leave 4 out; closest first, 3 and 4 pair up and {1, 2} cannot reach 4.
        val p1 = photo(1, dhash = bits(6))
        val p2 = photo(2, dhash = 0)
        val p3 = photo(3, dhash = bits(12) xor bits(6))
        val p4 = photo(4, dhash = (bits(12) xor bits(6)) or (1L shl 40))
        val expected = listOf(listOf(1L, 2L), listOf(3L, 4L))

        assertEquals(expected, similarGroups(listOf(p1 to p2, p2 to p3, p3 to p4)))
        assertEquals(expected, similarGroups(listOf(p3 to p4, p2 to p3, p1 to p2)))
    }

    @Test
    fun `an original and its copy stay apart even when a third photo pairs with both`() {
        val original = SimilarPhoto(1, 0, 4000, 3000, null, pairId = 2)
        val copy = SimilarPhoto(2, 0, 4000, 3000, null, pairId = 1)
        val other = photo(3)

        assertEquals(listOf(listOf(1L, 3L)), groupsOf(original to other, copy to other))
    }
}
