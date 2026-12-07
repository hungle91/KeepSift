package com.xocami.keepsift.core.action

import com.xocami.keepsift.core.db.CleanupAction
import org.junit.Assert.assertEquals
import org.junit.Test

class ActionStateTest {
    // 1 in the library, 2 in the trash, 3 gone.
    private val before = mapOf(1L to false, 2L to true)

    @Test
    fun `trash asks for what is still in the library`() {
        assertEquals(listOf(1L), CleanupAction.TRASH.asks(listOf(1, 2, 3), before))
    }

    @Test
    fun `delete asks for everything still there, trashed or not`() {
        assertEquals(listOf(1L, 2L), CleanupAction.DELETE_PERMANENTLY.asks(listOf(1, 2, 3), before))
    }

    @Test
    fun `restore asks for what is in the trash`() {
        assertEquals(listOf(2L), CleanupAction.RESTORE.asks(listOf(1, 2, 3), before))
    }

    @Test
    fun `restore is done once back in the library, failed while still in the trash`() {
        val after = mapOf(1L to false, 2L to true)

        assertEquals(Settled(listOf(1), listOf(2)), CleanupAction.RESTORE.settle(listOf(1, 2, 3), after))
    }

    @Test
    fun `trash is done once in the trash, failed while still in the library`() {
        val after = mapOf(1L to true, 2L to false)

        // 3 vanished during the dialog: neither.
        assertEquals(Settled(listOf(1), listOf(2)), CleanupAction.TRASH.settle(listOf(1, 2, 3), after))
    }

    @Test
    fun `delete is done once gone, failed while still there, trashed or not`() {
        val after = mapOf(2L to false, 3L to true)

        assertEquals(Settled(listOf(1), listOf(2, 3)), CleanupAction.DELETE_PERMANENTLY.settle(listOf(1, 2, 3), after))
    }
}
