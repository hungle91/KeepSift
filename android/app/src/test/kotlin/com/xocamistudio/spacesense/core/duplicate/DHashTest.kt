package com.xocamistudio.spacesense.core.duplicate

import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test

class DHashTest {
    private fun gray(v: Int) = (0xFF shl 24) or (v shl 16) or (v shl 8) or v

    private fun image(width: Int, height: Int, pixel: (x: Int, y: Int) -> Int) =
        IntArray(width * height) { pixel(it % width, it / width) }

    @Test
    fun `brightness falling to the right sets every bit`() {
        assertEquals(-1L, dHash(image(9, 8) { x, _ -> gray(255 - x * 20) }, 9, 8))
    }

    @Test
    fun `brightness rising to the right sets no bit`() {
        assertEquals(0L, dHash(image(9, 8) { x, _ -> gray(x * 20) }, 9, 8))
    }

    @Test
    fun `a flat image sets no bit`() {
        assertEquals(0L, dHash(image(90, 80) { _, _ -> gray(128) }, 90, 80))
    }

    @Test
    fun `row 0 column 0 is the highest bit`() {
        val pixels = image(9, 8) { x, y -> gray(if (x == 0 && y == 0) 200 else 100) }
        assertEquals(Long.MIN_VALUE, dHash(pixels, 9, 8))
    }

    @Test
    fun `the last bit compares row 7 columns 7 and 8`() {
        val pixels = image(9, 8) { x, y -> gray(if (x == 7 && y == 7) 200 else 100) }
        assertEquals(1L, dHash(pixels, 9, 8))
    }

    @Test
    fun `green weighs more than red`() {
        val pixels = image(9, 8) { x, _ -> if (x % 2 == 0) 0xFF00FF00.toInt() else 0xFFFF0000.toInt() }
        // Columns 0, 2, 4, 6 are green and brighter than the red column to their right.
        assertEquals(0b10101010L * 0x0101010101010101L, dHash(pixels, 9, 8))
    }

    @Test
    fun `an exact upscale gives the same hash`() {
        val base = image(9, 8) { x, y -> gray((x * 37 + y * 91) % 256) }
        val big = image(36, 32) { x, y -> base[(y / 4) * 9 + x / 4] }
        assertEquals(dHash(base, 9, 8), dHash(big, 36, 32))
    }

    @Test
    fun `sizes that do not divide by 9x8 average correctly`() {
        assertEquals(-1L, dHash(image(256, 171) { x, _ -> gray(255 - x) }, 256, 171))
        assertEquals(0L, dHash(image(256, 171) { x, _ -> gray(x) }, 256, 171))
    }

    @Test
    fun `alpha is ignored`() {
        val opaque = image(9, 8) { x, _ -> gray(x * 20) }
        val clear = IntArray(opaque.size) { opaque[it] and 0x00FFFFFF }
        assertEquals(dHash(opaque, 9, 8), dHash(clear, 9, 8))
    }

    @Test
    fun `images narrower than the grid are stretched over it`() {
        // A panorama thumbnail can be a few pixels high; pixel 0 covers cells 0 to 4.5, pixel 1 the rest.
        val pixels = image(2, 8) { x, _ -> gray(if (x == 0) 255 else 0) }
        assertEquals(0x1818181818181818L, dHash(pixels, 2, 8))
    }

    @Test
    fun `empty images are rejected`() {
        assertThrows(IllegalArgumentException::class.java) { dHash(IntArray(0), 0, 8) }
    }

    @Test
    fun `hamming counts differing bits`() {
        assertEquals(0, hamming(0x1234L, 0x1234L))
        assertEquals(64, hamming(0L, -1L))
        assertEquals(2, hamming(0b1010L, 0b0110L))
    }
}
