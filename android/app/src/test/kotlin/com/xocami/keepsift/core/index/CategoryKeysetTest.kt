package com.xocami.keepsift.core.index

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class CategoryKeysetTest {
    @Test
    fun `first page has no selection`() {
        assertNull(keysetSelection(null, null))
    }

    @Test
    fun `next page starts after the last size and id`() {
        val (selection, args) = keysetSelection(500, 7)!!
        assertEquals("(_size < ?) OR (_size = ? AND _id > ?)", selection)
        assertArrayEquals(arrayOf("500", "500", "7"), args)
    }

    @Test
    fun `a cursor with only one half is a mistake`() {
        assertNull(runCatching { keysetSelection(500, null) }.getOrNull())
    }
}
