package com.xocami.keepsift.core.duplicate

import org.junit.Assume.assumeTrue
import org.junit.Test
import java.io.File
import kotlin.random.Random
import kotlin.system.measureTimeMillis

/**
 * Times [similarGroupsAmong] on generated hashes and writes the table of docs/DHASH_CALIBRATION.md to
 * build/app/reports/similar-benchmark.md. Runs only with -Pbenchmark=true.
 */
class SimilarGroupsBenchmarkTest {
    @Test
    fun measure() {
        assumeTrue("needs -Pbenchmark=true", System.getProperty("benchmark") != null)
        similarGroupsAmong(library(5_000, clustered = 0.3, lookAlike = 500))

        val rows = listOf(20_000, 100_000).flatMap { count ->
            listOf(0.3 to 0, 0.7 to 0, 0.3 to 3_000).map { (clustered, lookAlike) ->
                val photos = library(count, clustered, lookAlike)
                var groups = 0
                val millis = (1..2).minOf { measureTimeMillis { groups = similarGroupsAmong(photos).size } }
                "| $count | ${(clustered * 100).toInt()}% | $lookAlike | $groups | $millis |"
            }
        }
        val header = listOf("| Số ảnh | Ảnh trong cụm nhỏ | Ảnh trong cụm lớn | Số nhóm | Thời gian (ms) |", "| --- | --- | --- | --- | --- |")
        val report = (header + rows).joinToString("\n", postfix = "\n")
        val out = File(System.getProperty("reportDir"), "similar-benchmark.md")
        out.parentFile.mkdirs()
        out.writeText(report)
        println(report)
        println("Written to $out")
    }

    /**
     * [count] photos of one shape: the first [lookAlike] at most 2 bits from one hash, so every two of
     * those pair; of the rest the share [clustered] in clusters of 2 to 10 at most 4 bits from their
     * centre, and the others alone.
     */
    private fun library(count: Int, clustered: Double, lookAlike: Int): List<SimilarPhoto> {
        val random = Random(count + lookAlike)
        fun near(hash: Long, bits: Int) = (0 until random.nextInt(bits + 1)).fold(hash) { h, _ -> h xor (1L shl random.nextInt(64)) }
        val big = random.nextLong()
        val hashes = ArrayList<Long>(count)
        repeat(lookAlike) { hashes += near(big, 2) }
        val alone = ((count - lookAlike) * (1 - clustered)).toInt()
        repeat(alone) { hashes += random.nextLong() }
        while (hashes.size < count) {
            val centre = random.nextLong()
            repeat(minOf(random.nextInt(2, 11), count - hashes.size)) { hashes += near(centre, 4) }
        }
        return hashes.shuffled(random).mapIndexed { i, hash -> SimilarPhoto(i + 1L, hash, 4000, 3000, dateTaken = null) }
    }
}
