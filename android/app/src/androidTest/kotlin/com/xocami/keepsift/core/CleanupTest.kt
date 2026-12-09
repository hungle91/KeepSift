package com.xocami.keepsift.core

import android.content.ContentResolver
import android.os.Bundle
import android.provider.MediaStore
import androidx.test.core.app.ActivityScenario
import androidx.test.ext.junit.runners.AndroidJUnit4
import androidx.test.platform.app.InstrumentationRegistry
import androidx.test.rule.GrantPermissionRule
import androidx.test.uiautomator.By
import androidx.test.uiautomator.UiDevice
import com.xocami.keepsift.ActionTestActivity
import com.xocami.keepsift.core.TestMedia.appPhoto
import com.xocami.keepsift.core.TestMedia.jpeg
import com.xocami.keepsift.core.action.ActionExecutor
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.index.MediaIndexer
import com.xocami.keepsift.core.index.MediaItems
import com.xocami.keepsift.core.index.visualPermissions
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.async
import kotlinx.coroutines.runBlocking
import kotlinx.coroutines.withTimeout
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Rule
import org.junit.Test
import org.junit.runner.RunWith
import java.util.regex.Pattern

@RunWith(AndroidJUnit4::class)
class CleanupTest {
    @get:Rule
    val access: GrantPermissionRule = GrantPermissionRule.grant(*visualPermissions())

    private val context = TestMedia.context
    private val db = KeepSiftDatabase.get(context)
    private val media = MediaItems(db, context.contentResolver)
    private lateinit var scenario: ActivityScenario<ActionTestActivity>
    private lateinit var actions: ActionExecutor

    @Before
    fun setUp() {
        TestMedia.clear()
        scenario = ActivityScenario.launch(ActionTestActivity::class.java)
        scenario.onActivity { actions = it.actions }
    }

    @After
    fun tearDown() {
        scenario.close()
        TestMedia.clear()
    }

    @Test
    fun trashRestoreAndDeleteThroughTheSystemDialog() {
        val photos = listOf(appPhoto("clean_a.jpg", jpeg(6)), appPhoto("clean_b.jpg", jpeg(7)))
        MediaIndexer(context, db).refresh()
        assertTrue(indexed().containsAll(photos))

        val trashed = agreed { trash(photos) }
        assertEquals(photos, trashed.doneIds)
        assertTrue(trashed.failedIds.isEmpty())
        assertTrue(media.trash().map { it.id }.containsAll(photos))
        assertFalse(indexed().any(photos::contains))

        val restored = agreed { restore(photos.take(1)) }
        assertEquals(photos.take(1), restored.doneIds)
        assertTrue(photos[0] in indexed())
        assertEquals(listOf(photos[1]), media.trash().map { it.id }.filter(photos::contains))

        assertEquals(photos.sorted(), stored(photos).sorted())
        val deleted = agreed { delete(photos) }
        assertEquals(photos, deleted.doneIds)
        assertTrue(stored(photos).isEmpty())
        assertFalse(indexed().any(photos::contains))
    }

    private fun agreed(action: suspend ActionExecutor.() -> CleanupOutcome?): CleanupOutcome {
        val outcome = CoroutineScope(Dispatchers.Main).async { actions.action() }
        // A click can land while the dialog is still animating in and be lost, so it is repeated until the action ends.
        TestMedia.waitFor("the cleanup action to end", timeoutMs = 60_000) {
            if (outcome.isCompleted) true else allowIfShown().let { null }
        }
        return checkNotNull(runBlocking { outcome.await() }) { "dialog dismissed" }
    }

    private fun allowIfShown() {
        val device = UiDevice.getInstance(InstrumentationRegistry.getInstrumentation())
        val button = device.findObject(By.res("android:id/button1"))
            ?: device.findObject(By.text(Pattern.compile("^allow$", Pattern.CASE_INSENSITIVE)).clickable(true))
        button?.click()
    }

    private fun indexed() = db.mediaIndex().all().map { it.mediaId }

    private fun stored(ids: List<Long>): List<Long> {
        val args = Bundle().apply {
            putString(ContentResolver.QUERY_ARG_SQL_SELECTION, "${MediaStore.MediaColumns._ID} IN (${ids.joinToString()})")
            putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
        }
        val images = MediaStore.Images.Media.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)
        return checkNotNull(context.contentResolver.query(images, arrayOf(MediaStore.MediaColumns._ID), args, null)).use {
            buildList { while (it.moveToNext()) add(it.getLong(0)) }
        }
    }
}
