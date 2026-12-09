package com.xocami.keepsift.core.duplicate

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test
import kotlin.random.Random

class SimilarGroupsAmongTest {
    private val day = 24 * 60 * 60 * 1000L

    @Test
    fun `photos within T group however far apart they were taken, and undated ones too`() {
        val photos = listOf(
            SimilarPhoto(4, dhash = -1, 4000, 3000, dateTaken = 0),
            SimilarPhoto(3, dhash = 0b111, 4000, 3000, dateTaken = null),
            SimilarPhoto(2, dhash = 0b1, 4000, 3000, dateTaken = 900 * day),
            SimilarPhoto(1, dhash = 0, 4000, 3000, dateTaken = 0),
        )

        assertEquals(listOf(listOf(1L, 2L, 3L)), similarGroupsAmong(photos))
    }

    @Test
    fun `a hundred photos with one hash split by id into groups of 30`() {
        val photos = (1L..100L).map { SimilarPhoto(it, dhash = 42, 4000, 3000, dateTaken = null) }.shuffled(Random(1))

        val groups = similarGroupsAmong(photos)

        assertEquals(listOf(30, 30, 30, 10), groups.map { it.size })
        assertEquals((1L..30L).toList(), groups.first())
    }

    @Test
    fun `a cancel partway stops the comparison`() {
        val photos = (1L..10L).map { SimilarPhoto(it, dhash = 0, 4000, 3000, dateTaken = null) }
        var checks = 0

        assertThrows(IllegalStateException::class.java) {
            similarGroupsAmong(photos) { check(++checks < 5) }
        }
        assertEquals(5, checks)
    }

    @Test
    fun `groups are those of comparing every pair`() {
        for (seed in 1..5) {
            for ((name, photos) in libraries(Random(seed))) {
                val everyPair = photos.flatMapIndexed { i, a -> photos.drop(i + 1).map { b -> a to b } }.shuffled(Random(seed))
                val expected = similarGroups(everyPair)

                assertTrue("$name, seed $seed: no group to compare", expected.isNotEmpty())
                assertEquals("$name, seed $seed", expected, similarGroupsAmong(photos))
                for (t in MIN_HAMMING until MAX_HAMMING) {
                    assertEquals("$name, seed $seed, T $t", similarGroups(everyPair, t), similarGroupsAmong(photos, t))
                }
            }
        }
    }

    private val shapes = listOf(4000 to 3000, 3000 to 4000, 3000 to 3000, 4200 to 3000, 4500 to 3000)

    private fun Random.flip(hash: Long, bits: Int) = (0 until bits).fold(hash) { h, _ -> h xor (1L shl nextInt(64)) }

    private fun libraries(random: Random): Map<String, List<SimilarPhoto>> {
        // Members up to 5 bits from their centre: pairs within T, pairs past it, and groups near the 2T diameter.
        val clustered = (1..80).flatMap { val centre = random.nextLong(); List(random.nextInt(1, 13)) { random.flip(centre, random.nextInt(6)) } }
        // Each hash 3 bits from the last, so chains have to be cut.
        val chains = (1..10).flatMap { generateSequence(random.nextLong()) { random.flip(it, 3) }.take(25) }
        val sameHash = List(70) { 7L } + List(40) { random.nextLong() }
        return mapOf(
            "uniform shape" to library(random, clustered, shapes.take(1)),
            "mixed shapes" to library(random, clustered + clustered, shapes),
            "chains" to library(random, chains, shapes.take(2)),
            "one hash" to library(random, sameHash, shapes.take(1)),
        )
    }

    /** Ids in an order unrelated to both the hashes and the list. */
    private fun library(random: Random, hashes: List<Long>, shapes: List<Pair<Int, Int>>): List<SimilarPhoto> {
        val ids = (1L..hashes.size).shuffled(random)
        return hashes.mapIndexed { i, hash ->
            val (width, height) = shapes.random(random)
            SimilarPhoto(ids[i], hash, width, height, dateTaken = null)
        }.shuffled(random)
    }
}
