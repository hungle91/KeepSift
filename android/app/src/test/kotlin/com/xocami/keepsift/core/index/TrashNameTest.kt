package com.xocami.keepsift.core.index

import org.junit.Assert.assertEquals
import org.junit.Test

class TrashNameTest {
    @Test
    fun `the trash prefix MediaStore adds is dropped`() {
        assertEquals("IMG_2041.jpg", trashName(".trashed-1767225600-IMG_2041.jpg"))
    }

    @Test
    fun `a name without the prefix stays as it is`() {
        assertEquals("VID_0302.mp4", trashName("VID_0302.mp4"))
        assertEquals(".trashed-notes.jpg", trashName(".trashed-notes.jpg"))
    }

    @Test
    fun `no name, or only the prefix, is null`() {
        assertEquals(null, trashName(null))
        assertEquals(null, trashName(".trashed-1767225600-"))
    }
}
