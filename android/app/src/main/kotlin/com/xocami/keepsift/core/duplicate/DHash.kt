package com.xocami.keepsift.core.duplicate

import kotlin.math.ceil
import kotlin.math.floor
import kotlin.math.max
import kotlin.math.min

private const val GRID_W = 9
private const val GRID_H = 8

/**
 * 64-bit difference hash of an ARGB image (§5.3). The image is converted to luma, box-averaged
 * down to 9×8 here rather than by the platform, so Android and the JVM calibration tool agree
 * bit for bit. Bit 63 is row 0, column 0; a bit is 1 when its pixel is brighter than the one
 * to its right.
 */
fun dHash(argb: IntArray, width: Int, height: Int): Long {
    val grid = boxLuma(argb, width, height, GRID_W, GRID_H)
    var hash = 0L
    for (row in 0 until GRID_H) {
        for (col in 0 until GRID_W - 1) {
            hash = hash shl 1
            if (grid[row * GRID_W + col] > grid[row * GRID_W + col + 1]) hash = hash or 1L
        }
    }
    return hash
}

fun hamming(a: Long, b: Long): Int = java.lang.Long.bitCount(a xor b)

internal fun luma(argb: Int): Int =
    (299 * (argb shr 16 and 0xFF) + 587 * (argb shr 8 and 0xFF) + 114 * (argb and 0xFF)) / 1000

/** Luma of an ARGB image box-averaged down to [dstWidth]×[dstHeight], row by row. */
internal fun boxLuma(argb: IntArray, width: Int, height: Int, dstWidth: Int, dstHeight: Int): DoubleArray {
    require(width > 0 && height > 0) { "empty image ${width}x$height" }
    require(argb.size >= width * height) { "${argb.size} pixels for ${width}x$height" }

    val xSpans = spans(width, dstWidth)
    val ySpans = spans(height, dstHeight)
    val sum = DoubleArray(dstWidth * dstHeight)
    val weight = DoubleArray(dstWidth * dstHeight)
    for (y in 0 until height) {
        for (x in 0 until width) {
            val value = luma(argb[y * width + x])
            for ((cy, wy) in ySpans[y]) {
                for ((cx, wx) in xSpans[x]) {
                    val w = wx * wy
                    sum[cy * dstWidth + cx] += value * w
                    weight[cy * dstWidth + cx] += w
                }
            }
        }
    }
    return DoubleArray(sum.size) { sum[it] / weight[it] }
}

/** For each source index, the target cells it overlaps and by how much. */
private fun spans(src: Int, dst: Int): Array<List<Pair<Int, Double>>> =
    Array(src) { i ->
        val start = i.toDouble() * dst / src
        val end = (i + 1).toDouble() * dst / src
        (floor(start).toInt() until ceil(end).toInt()).map { cell ->
            cell to min(end, cell + 1.0) - max(start, cell.toDouble())
        }
    }
