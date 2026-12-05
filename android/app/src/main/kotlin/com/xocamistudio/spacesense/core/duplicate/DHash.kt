package com.xocamistudio.spacesense.core.duplicate

import kotlin.math.ceil
import kotlin.math.floor
import kotlin.math.max
import kotlin.math.min

/** Bump when [dHash] changes, so `hash_cache` rows from an older version are recomputed (§5.3). */
const val HASH_VERSION = 1

private const val GRID_W = 9
private const val GRID_H = 8

/**
 * 64-bit difference hash of an ARGB image (§5.3). The image is converted to luma, box-averaged
 * down to 9×8 here rather than by the platform, so Android and the JVM calibration tool agree
 * bit for bit. Bit 63 is row 0, column 0; a bit is 1 when its pixel is brighter than the one
 * to its right.
 */
fun dHash(argb: IntArray, width: Int, height: Int): Long {
    require(width > 0 && height > 0) { "empty image ${width}x$height" }
    require(argb.size >= width * height) { "${argb.size} pixels for ${width}x$height" }

    val xSpans = spans(width, GRID_W)
    val ySpans = spans(height, GRID_H)
    val sum = DoubleArray(GRID_W * GRID_H)
    val weight = DoubleArray(GRID_W * GRID_H)
    for (y in 0 until height) {
        for (x in 0 until width) {
            val p = argb[y * width + x]
            val luma = (299 * (p shr 16 and 0xFF) + 587 * (p shr 8 and 0xFF) + 114 * (p and 0xFF)) / 1000
            for ((cy, wy) in ySpans[y]) {
                for ((cx, wx) in xSpans[x]) {
                    val w = wx * wy
                    sum[cy * GRID_W + cx] += luma * w
                    weight[cy * GRID_W + cx] += w
                }
            }
        }
    }

    var hash = 0L
    for (row in 0 until GRID_H) {
        for (col in 0 until GRID_W - 1) {
            val left = sum[row * GRID_W + col] / weight[row * GRID_W + col]
            val right = sum[row * GRID_W + col + 1] / weight[row * GRID_W + col + 1]
            hash = hash shl 1
            if (left > right) hash = hash or 1L
        }
    }
    return hash
}

fun hamming(a: Long, b: Long): Int = java.lang.Long.bitCount(a xor b)

/** For each source index, the target cells it overlaps and by how much. */
private fun spans(src: Int, dst: Int): Array<List<Pair<Int, Double>>> =
    Array(src) { i ->
        val start = i.toDouble() * dst / src
        val end = (i + 1).toDouble() * dst / src
        (floor(start).toInt() until ceil(end).toInt()).map { cell ->
            cell to min(end, cell + 1.0) - max(start, cell.toDouble())
        }
    }
