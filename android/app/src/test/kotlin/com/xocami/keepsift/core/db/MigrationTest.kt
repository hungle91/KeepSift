package com.xocami.keepsift.core.db

import androidx.room.testing.MigrationTestHelper
import androidx.test.platform.app.InstrumentationRegistry
import org.junit.Assert.assertEquals
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class MigrationTest {
    @get:Rule
    val helper = MigrationTestHelper(InstrumentationRegistry.getInstrumentation(), KeepSiftDatabase::class.java)

    private val file = InstrumentationRegistry.getInstrumentation().targetContext.getDatabasePath("mvp").absolutePath

    @Test
    fun mvpSchemaKeepsItsRowsAndGainsCompressed() {
        helper.createDatabase(file, 1).apply {
            execSQL("INSERT INTO cleanup_log (ts, action, count, bytes) VALUES (5, 'TRASH', 2, 300)")
            close()
        }
        val db = helper.runMigrationsAndValidate(file, 4, true)
        db.query("SELECT bytes FROM cleanup_log").use {
            it.moveToFirst()
            assertEquals(300L, it.getLong(0))
        }
        db.execSQL("INSERT INTO compressed (media_id, pair_id, size, date_modified, ts) VALUES (1, 2, 10, 20, 30)")
        db.query("SELECT pair_id FROM compressed WHERE media_id = 1").use {
            it.moveToFirst()
            assertEquals(2L, it.getLong(0))
        }
    }
}
