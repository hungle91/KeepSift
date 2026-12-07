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

/**
 * Moves media to the system trash through its confirmation dialog, then records what moved (§5.4).
 * One dialog at a time; call on the main thread.
 */
class ActionExecutor(private val activity: Activity, private val db: KeepSiftDatabase) {
    private val resolver = activity.contentResolver
    private var busy = false
    private var pending: CompletableDeferred<Boolean>? = null

    /** Null when the user dismisses the dialog. Ids gone or already in the trash are dropped without a dialog. */
    suspend fun trash(ids: List<Long>): CleanupOutcome? {
        if (busy) throw FlutterError("busy", "A cleanup dialog is already open", null)
        busy = true
        try {
            val before = withContext(Dispatchers.IO) { trashed(ids) }
            val eligible = ids.filter { before[it] == false }
            if (eligible.isNotEmpty() && !confirm(MediaStore.createTrashRequest(resolver, eligible.map(::uriOf), true))) {
                return null
            }
            // The dialog answers for the whole batch, so each item is checked again.
            val after = withContext(Dispatchers.IO) { trashed(eligible) }
            val done = eligible.filter { after[it] == true }
            val failed = eligible.filter { after[it] == false }
            val failedSet = failed.toSet()
            val bytes = withContext(Dispatchers.IO) {
                forget(db, ids.filterNot(failedSet::contains), done, CleanupAction.TRASH, System.currentTimeMillis())
            }
            return CleanupOutcome(done, failed, bytes)
        } finally {
            busy = false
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
