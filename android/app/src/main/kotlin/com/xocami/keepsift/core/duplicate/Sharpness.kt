package com.xocami.keepsift.core.duplicate

import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

private const val SHARPNESS_EDGE = 128

/**
 * Variance of the 4-neighbour Laplacian of the luma, after a box-average down to a long side of
 * 128 px (§5.3 Recommender). Only compared within a group, so the scale has no unit.
 */
fun sharpness(argb: IntArray, width: Int, height: Int): Double {
    val scale = min(1.0, SHARPNESS_EDGE.toDouble() / max(width, height))
    val w = max(1, (width * scale).roundToInt())
    val h = max(1, (height * scale).roundToInt())
    if (w < 3 || h < 3) return 0.0
    val gray = boxLuma(argb, width, height, w, h)

    var sum = 0.0
    var sumOfSquares = 0.0
    for (y in 1 until h - 1) {
        for (x in 1 until w - 1) {
            val i = y * w + x
            val laplacian = gray[i - w] + gray[i + w] + gray[i - 1] + gray[i + 1] - 4 * gray[i]
            sum += laplacian
            sumOfSquares += laplacian * laplacian
        }
    }
    val n = (w - 2) * (h - 2)
    val mean = sum / n
    return sumOfSquares / n - mean * mean
}

/** Mean luma, 0 to 255, with the luma of [dHash]; stage 2 leaves out photos below a threshold (§5.3). */
fun brightness(argb: IntArray, width: Int, height: Int): Double = boxLuma(argb, width, height, 1, 1)[0]
