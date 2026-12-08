package com.xocami.keepsift.core.action

import android.app.Activity
import android.app.PendingIntent
import android.content.ContentResolver
import android.net.Uri
import android.os.Bundle
import android.provider.MediaStore
import android.provider.MediaStore.Files.FileColumns
import android.provider.MediaStore.MediaColumns
import com.xocami.keepsift.core.CategoryKind
import com.xocami.keepsift.core.CleanupOutcome
import com.xocami.keepsift.core.FlutterError
import com.xocami.keepsift.core.db.CleanupAction
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.index.CLEANABLE_TYPES
import com.xocami.keepsift.core.index.FILES
import com.xocami.keepsift.core.index.IMAGES
import com.xocami.keepsift.core.index.PROJECTION
import com.xocami.keepsift.core.index.VIDEOS
import com.xocami.keepsift.core.index.kindOfMediaType
import com.xocami.keepsift.core.index.readEntries
import com.xocami.keepsift.core.index.uriOf
import kotlinx.coroutines.CompletableDeferred
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

// SQLite on Android 11 rejects a statement with more than 999 bound values.
private const val MAX_BOUND_IDS = 999
private const val REQUEST_CODE = 4401

/** A photo, video or audio file MediaStore still has: in the trash or not, and the bytes it takes. */
private data class Stored(val trashed: Boolean, val kind: CategoryKind, val size: Long)

/** What an agreed dialog did: [done] by the action, [failed] still where they were. */
internal data class Settled(val done: List<Long>, val failed: List<Long>)

/** The ids the dialog asks for, from [trashed]: each id MediaStore still has, and whether it is in the trash. */
internal fun CleanupAction.asks(ids: List<Long>, trashed: Map<Long, Boolean>): List<Long> = when (this) {
    CleanupAction.TRASH -> ids.filter { trashed[it] == false }
    // An item already in the trash still takes space, so it is deleted too.
    CleanupAction.DELETE_PERMANENTLY -> ids.filter(trashed::containsKey)
    CleanupAction.RESTORE -> ids.filter { trashed[it] == true }
}

/** Each of [asked] by [trashed] read again after the user agreed; the dialog answers for the whole batch. */
internal fun CleanupAction.settle(asked: List<Long>, trashed: Map<Long, Boolean>): Settled = when (this) {
    CleanupAction.TRASH -> Settled(asked.filter { trashed[it] == true }, asked.filter { trashed[it] == false })
    CleanupAction.DELETE_PERMANENTLY -> Settled(asked.filterNot(trashed::containsKey), asked.filter(trashed::containsKey))
    CleanupAction.RESTORE -> Settled(asked.filter { trashed[it] == false }, asked.filter { trashed[it] == true })
}

/**
 * Moves photos, videos and audio to the system trash, deletes them or restores them, through the system confirmation
 * dialog, then records what it did (§5.4). One dialog at a time; call on the main thread.
 */
class ActionExecutor(private val activity: Activity, private val db: KeepSiftDatabase) {
    private val resolver = activity.contentResolver
    private var busy = false
    private var pending: CompletableDeferred<Boolean>? = null

    /** Null when the user dismisses the dialog. Ids gone or already in the trash are dropped without a dialog. */
    suspend fun trash(ids: List<Long>): CleanupOutcome? = perform(ids, CleanupAction.TRASH)

    /** Null when the user dismisses the dialog. Ids gone are dropped without a dialog. */
    suspend fun delete(ids: List<Long>): CleanupOutcome? = perform(ids, CleanupAction.DELETE_PERMANENTLY)

    /**
     * Null when the user dismisses the dialog. Ids gone are dropped without a dialog; ids already out of
     * the trash, such as restored in a gallery app, count as restored.
     */
    suspend fun restore(ids: List<Long>): CleanupOutcome? = perform(ids, CleanupAction.RESTORE)

    /** What the cleanups since the last scan removed, for a restore to bring their groups back. */
    private var removals: Removals? = null

    private suspend fun perform(ids: List<Long>, action: CleanupAction): CleanupOutcome? {
        if (busy) throw FlutterError("busy", "A cleanup dialog is already open", null)
        busy = true
        try {
            val before = withContext(Dispatchers.IO) { stored(ids) }
            val asked = action.asks(ids, before.mapValues { it.value.trashed })
            if (asked.isNotEmpty() && !confirm(request(action, asked.map { uriOf(it, before.getValue(it).kind) }))) return null
            val after = withContext(Dispatchers.IO) { stored(asked) }
            val (done, failed) = action.settle(asked, after.mapValues { it.value.trashed })
            // From MediaStore, not the index: what is in the trash is no longer indexed.
            val bytes = done.sumOf { before.getValue(it).size }
            val now = System.currentTimeMillis()
            if (action == CleanupAction.RESTORE) {
                val back = ids.filter { before[it]?.trashed == false } + done
                val byKind = back.groupBy { before.getValue(it).kind }
                removals = withContext(Dispatchers.IO) {
                    // Audio goes back to the trash list and S07 only: it is not indexed (§5.1).
                    val entries = entries(byKind[CategoryKind.IMAGE].orEmpty(), MediaKind.IMAGE) +
                        entries(byKind[CategoryKind.VIDEO].orEmpty(), MediaKind.VIDEO)
                    reinstate(db, entries, done.size, bytes, now, removals)
                }
                return CleanupOutcome(back, failed, bytes)
            }
            val failedSet = failed.toSet()
            removals = withContext(Dispatchers.IO) {
                forget(db, ids.filterNot(failedSet::contains), done.size, bytes, action, now, removals)
            }
            return CleanupOutcome(done, failed, bytes)
        } finally {
            busy = false
        }
    }

    private fun request(action: CleanupAction, uris: List<Uri>): PendingIntent = when (action) {
        CleanupAction.TRASH -> MediaStore.createTrashRequest(resolver, uris, true)
        CleanupAction.DELETE_PERMANENTLY -> MediaStore.createDeleteRequest(resolver, uris)
        CleanupAction.RESTORE -> MediaStore.createTrashRequest(resolver, uris, false)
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

    /** The index rows of [ids], all of [kind], read again from MediaStore; an id it cannot index is left out. */
    private fun entries(ids: List<Long>, kind: MediaKind): List<MediaEntry> = ids.chunked(MAX_BOUND_IDS).flatMap { chunk ->
        val selection = "${MediaColumns._ID} IN (${chunk.joinToString(",") { "?" }})"
        val collection = if (kind == MediaKind.VIDEO) VIDEOS else IMAGES
        checkNotNull(resolver.query(collection, PROJECTION, selection, chunk.map(Long::toString).toTypedArray(), null)) {
            "MediaStore query returned null"
        }.use { readEntries(it, kind).filterNotNull() }
    }

    /** Each photo, video and audio file of [ids] MediaStore still has, in the trash or not. */
    private fun stored(ids: List<Long>): Map<Long, Stored> = buildMap {
        for (chunk in ids.chunked(MAX_BOUND_IDS)) {
            val args = Bundle().apply {
                putString(
                    ContentResolver.QUERY_ARG_SQL_SELECTION,
                    "${FileColumns._ID} IN (${chunk.joinToString(",") { "?" }}) AND $CLEANABLE_TYPES",
                )
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, chunk.map(Long::toString).toTypedArray())
                putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE)
            }
            val columns = arrayOf(FileColumns._ID, FileColumns.IS_TRASHED, FileColumns.MEDIA_TYPE, FileColumns.SIZE)
            // Null would read as "all gone" and drop them from the result, so it fails instead.
            checkNotNull(resolver.query(FILES, columns, args, null)) { "MediaStore query returned null" }.use {
                while (it.moveToNext()) {
                    put(it.getLong(0), Stored(it.getInt(1) == 1, kindOfMediaType(it.getInt(2)), it.getLong(3)))
                }
            }
        }
    }
}
