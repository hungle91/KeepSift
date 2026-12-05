package com.xocami.keepsift.core.duplicate

import org.junit.Assert.assertEquals
import org.junit.Test

class BurstPairsTest {
    private fun taken(id: Long, minutes: Long?) = SimilarPhoto(id, 0, 4000, 3000, minutes?.let { it * 60_000L })

    @Test
    fun `only photos within W of each other are compared`() {
        val photos = listOf(taken(1, 0), taken(2, 29), taken(3, 31), taken(4, 61), taken(5, null))
        val compared = mutableSetOf<Pair<Long, Long>>()

        burstPairs(photos) { a, b -> compared += a.id to b.id; true }

        assertEquals(setOf(1L to 2L, 2L to 3L, 3L to 4L), compared)
    }

    @Test
    fun `only pairs that can pair are kept`() {
        val photos = listOf(taken(1, 0), taken(2, 1), SimilarPhoto(3, -1, 4000, 3000, 0))

        assertEquals(listOf(1L to 2L), burstPairs(photos).map { (a, b) -> a.id to b.id })
    }
}
