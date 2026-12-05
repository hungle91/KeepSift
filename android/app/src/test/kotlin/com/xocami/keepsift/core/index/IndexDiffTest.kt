package com.xocami.keepsift.core.index

import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import org.junit.Assert.assertEquals
import org.junit.Test

class IndexDiffTest {
    private fun media(id: Long, size: Long = 100, dateModified: Long = 10, isFavorite: Boolean = false) = MediaEntry(
        mediaId = id,
        kind = MediaKind.IMAGE,
        size = size,
        width = 4000,
        height = 3000,
        dateTaken = null,
        dateModified = dateModified,
        bucket = "Camera",
        relativePath = "DCIM/Camera/",
        isFavorite = isFavorite,
        isScreenshot = false,
    )

    @Test
    fun firstRefreshAddsEverything() {
        assertEquals(IndexDiff(listOf(media(1), media(2)), emptyList()), diff(listOf(media(1), media(2)), emptyList()))
    }

    @Test
    fun unchangedRowsAreNotWritten() {
        assertEquals(IndexDiff(emptyList(), emptyList()), diff(listOf(media(1)), listOf(media(1))))
    }

    @Test
    fun newChangedAndMissingRows() {
        val stored = listOf(media(1), media(2), media(3))
        val current = listOf(media(1), media(2, size = 200), media(4))
        assertEquals(IndexDiff(listOf(media(2, size = 200), media(4)), listOf(3L)), diff(current, stored))
    }

    @Test
    fun favoriteChangeWithoutNewDateModifiedIsWritten() {
        val d = diff(listOf(media(1, isFavorite = true)), listOf(media(1)))
        assertEquals(listOf(media(1, isFavorite = true)), d.upserts)
    }

    @Test
    fun skippedRowLosesItsOldEntry() {
        // A skipped row is absent from the current list, so its stale entry must go.
        assertEquals(listOf(2L), diff(listOf(media(1)), listOf(media(1), media(2))).removedIds)
    }
}
