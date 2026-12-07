package com.xocami.keepsift.core.action

import android.app.Activity
import android.app.PendingIntent
import android.content.ContentResolver
import android.os.Bundle
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import com.xocami.keepsift.core.CleanupOutcome
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.index.IMAGES
import com.xocami.keepsift.core.index.uriOf
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

// SQLite on Android 11 rejects a statement with more than 999 bound values.
private const val MAX_BOUND_IDS = 999
private const val REQUEST_CODE = 4401

/** What an agreed dialog did: [done] by the action, [failed] still where they were. */
internal data class Settled(val done: List<Long>, val failed: List<Long>)

/** The ids the dialog asks for, from [trashed]: each id MediaStore still has, and whether it is in the trash. */
internal fun CleanupAction.asks(ids: List<Long>, trashed: Map<Long, Boolean>): List<Long> = when (this) {
    CleanupAction.TRASH -> ids.filter { trashed[it] == false }
    // An item already in the trash still takes space, so it is deleted too.
    CleanupAction.DELETE_PERMANENTLY -> ids.filter(trashed::containsKey)
}

/** Each of [asked] by [trashed] read again after the user agreed; the dialog answers for the whole batch. */
internal fun CleanupAction.settle(asked: List<Long>, trashed: Map<Long, Boolean>): Settled = when (this) {
    CleanupAction.TRASH -> Settled(asked.filter { trashed[it] == true }, asked.filter { trashed[it] == false })
    CleanupAction.DELETE_PERMANENTLY -> Settled(asked.filterNot(trashed::containsKey), asked.filter(trashed::containsKey))
}

/**
 * Moves media to the system trash, or deletes it, through the system confirmation dialog, then records
 * what it did (§5.4). One dialog at a time; call on the main thread.
 */
class ActionExecutor(private val activity: Activity, private val db: KeepSiftDatabase) {
    private val resolver = activity.contentResolver
    private var busy = false
    private var pending: CompletableDeferred<Boolean>? = null

    /** Null when the user dismisses the dialog. Ids gone or already in the trash are dropped without a dialog. */
    suspend fun trash(ids: List<Long>): CleanupOutcome? = perform(ids, CleanupAction.TRASH)

    /** Null when the user dismisses the dialog. Ids gone are dropped without a dialog. */
    suspend fun delete(ids: List<Long>): CleanupOutcome? = perform(ids, CleanupAction.DELETE_PERMANENTLY)

    private suspend fun perform(ids: List<Long>, action: CleanupAction): CleanupOutcome? {
        if (busy) throw FlutterError("busy", "A cleanup dialog is already open", null)
        busy = true
        try {
            val asked = action.asks(ids, withContext(Dispatchers.IO) { trashed(ids) })
            if (asked.isNotEmpty() && !confirm(request(action, asked))) return null
            val (done, failed) = action.settle(asked, withContext(Dispatchers.IO) { trashed(asked) })
            val failedSet = failed.toSet()
            val bytes = withContext(Dispatchers.IO) {
                forget(db, ids.filterNot(failedSet::contains), done, action, System.currentTimeMillis())
            }
            return CleanupOutcome(done, failed, bytes)
        } finally {
            busy = false
        }
    }

    private fun request(action: CleanupAction, ids: List<Long>): PendingIntent {
        val uris = ids.map(::uriOf)
        return when (action) {
            CleanupAction.TRASH -> MediaStore.createTrashRequest(resolver, uris, true)
            CleanupAction.DELETE_PERMANENTLY -> MediaStore.createDeleteRequest(resolver, uris)
        }
    }

    /** From [Activity.onActivityResult]; false when the request is not ours. */
    fun onActivityResult(requestCode: Int, resultCode: Int): Boolean {
        if (requestCode != REQUEST_CODE) return false
        pending?.complete(resultCode == Activity.RESULT_OK)
        pending = null
        return true
    }

    private suspend fun confirm(request: PendingIntent): Boolean {
        val result = CompletableDeferred<Boolean>()
        pending = result
        try {
            activity.startIntentSenderForResult(request.intentSender, REQUEST_CODE, null, 0, 0, 0)
        } catch (e: Exception) {
            pending = null
            throw e
        }
        return result.await()
    }

    /** Each of [ids] MediaStore still has, and whether it is in the trash. */
    private fun trashed(ids: List<Long>): Map<Long, Boolean> = buildMap {
        for (chunk in ids.chunked(MAX_BOUND_IDS)) {
            val args = Bundle().apply {
                putString(ContentResolver.QUERY_ARG_SQL_SELECTION, "${MediaColumns._ID} IN (${chunk.joinToString(",") { "?" }})")
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, chunk.map(Long::toString).toTypedArray())
                putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
            }
            // Null would read as "all gone" and drop them from the result, so it fails instead.
            checkNotNull(resolver.query(IMAGES, arrayOf(MediaColumns._ID, MediaColumns.IS_TRASHED), args, null)) {
                "MediaStore query returned null"
            }.use {
                while (it.moveToNext()) put(it.getLong(0), it.getInt(1) == 1)
            }
        }
    }
}
