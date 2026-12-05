package com.xocami.keepsift.core.duplicate

import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class SharpnessTest {
    private fun gray(v: Int) = (0xFF shl 24) or (v shl 16) or (v shl 8) or v

    private fun image(width: Int, height: Int, pixel: (x: Int, y: Int) -> Int) =
        IntArray(width * height) { pixel(it % width, it / width) }

    @Test
    fun `a flat image has no sharpness`() {
        assertEquals(0.0, sharpness(image(300, 200) { _, _ -> gray(128) }, 300, 200), 0.0)
    }

    @Test
    fun `a checkerboard is sharper than the same checkerboard blurred`() {
        fun square(x: Int, y: Int) = if ((x / 8 + y / 8) % 2 == 0) 0 else 255
        val hard = image(256, 256) { x, y -> gray(square(x, y)) }
        // 7×7 mean blur, edges clamped.
        val soft = image(256, 256) { x, y ->
            var sum = 0
            for (dy in -3..3) for (dx in -3..3) sum += square((x + dx).coerceIn(0, 255), (y + dy).coerceIn(0, 255))
            gray(sum / 49)
        }

        assertTrue(sharpness(hard, 256, 256) > sharpness(soft, 256, 256))
    }

    @Test
    fun `a single bright pixel in a 3x3 image has a known variance`() {
        // Only the centre is inside: Laplacian 4 * 0 - 4 * 100 = -400, one value, variance 0.
        assertEquals(0.0, sharpness(image(3, 3) { x, y -> gray(if (x == 1 && y == 1) 100 else 0) }, 3, 3), 0.0)
    }

    @Test
    fun `alternating columns give the textbook Laplacian variance`() {
        // Columns 0, 100, 0, 100: interior Laplacian is +200 or -200 in equal numbers, variance 200².
        val stripes = image(4, 3) { x, _ -> gray(if (x % 2 == 0) 0 else 100) }

        assertEquals(40_000.0, sharpness(stripes, 4, 3), 1e-9)
    }

    @Test
    fun `black is 0 and white is 255 bright`() {
        assertEquals(0.0, brightness(image(10, 10) { _, _ -> gray(0) }, 10, 10), 1e-9)
        assertEquals(255.0, brightness(image(10, 10) { _, _ -> gray(255) }, 10, 10), 1e-9)
    }

    @Test
    fun `brightness is the mean luma`() {
        assertEquals(50.0, brightness(image(2, 1) { x, _ -> gray(if (x == 0) 0 else 100) }, 2, 1), 1e-9)
    }
}
