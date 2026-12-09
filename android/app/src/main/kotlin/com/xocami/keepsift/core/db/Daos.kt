package com.xocami.keepsift.core.db

import androidx.room.Dao
import androidx.room.Insert
import androidx.room.Query
import androidx.room.Transaction
import androidx.room.Upsert

// SQLite on Android 11 rejects a statement with more than 999 bound values.
private const val MAX_BOUND_IDS = 999

@Dao
interface MediaIndexDao {
    @Upsert
    fun upsert(entries: List<MediaEntry>)

    @Query("SELECT * FROM media_index")
    fun all(): List<MediaEntry>

    @Query("SELECT * FROM media_index WHERE media_id IN (:mediaIds)")
    fun byIdsChunk(mediaIds: List<Long>): List<MediaEntry>

    @Transaction
    fun byIds(mediaIds: List<Long>): List<MediaEntry> = mediaIds.chunked(MAX_BOUND_IDS).flatMap(::byIdsChunk)

    @Query("DELETE FROM media_index WHERE media_id IN (:mediaIds)")
    fun deleteChunk(mediaIds: List<Long>)

    @Transaction
    fun delete(mediaIds: List<Long>) = mediaIds.chunked(MAX_BOUND_IDS).forEach(::deleteChunk)
}

@Dao
interface HashCacheDao {
    @Upsert
    fun upsert(entries: List<HashEntry>)

    /** Rows still matching the indexed file and the current hash algorithm (§6). */
    @Query(
        "SELECT h.* FROM hash_cache h JOIN media_index m ON m.media_id = h.media_id " +
            "AND m.date_modified = h.date_modified AND m.size = h.size " +
            "WHERE h.hash_version = :hashVersion",
    )
    fun valid(hashVersion: Int): List<HashEntry>

    @Query("DELETE FROM hash_cache WHERE media_id IN (:mediaIds)")
    fun deleteChunk(mediaIds: List<Long>)

    @Transaction
    fun delete(mediaIds: List<Long>) = mediaIds.chunked(MAX_BOUND_IDS).forEach(::deleteChunk)
}

@Dao
interface DupGroupDao {
    /** Ties keep the order the groups were inserted in. */
    @Query("SELECT * FROM dup_group ORDER BY bytes_reclaimable DESC, group_id")
    fun all(): List<DupGroupEntry>

    @Query("DELETE FROM dup_group")
    fun clear()

    @Insert
    fun insert(groups: List<DupGroupEntry>)

    @Transaction
    fun replaceAll(groups: List<DupGroupEntry>) {
        clear()
        insert(groups)
    }

    @Query("SELECT * FROM scan_summary WHERE id = 0")
    fun summary(): ScanSummaryEntry?

    @Upsert
    fun upsertSummary(summary: ScanSummaryEntry)

    @Transaction
    fun saveScan(groups: List<DupGroupEntry>, summary: ScanSummaryEntry) {
        replaceAll(groups)
        upsertSummary(summary)
    }
}

@Dao
interface CleanupLogDao {
    @Insert
    fun insert(entry: CleanupEntry)

    @Query("SELECT * FROM cleanup_log ORDER BY ts DESC, id DESC")
    fun all(): List<CleanupEntry>

    @Query("SELECT COALESCE(SUM(bytes), 0) FROM cleanup_log WHERE action = 'DELETE_PERMANENTLY'")
    fun freedBytes(): Long
}

@Dao
interface CompressedDao {
    @Upsert
    fun upsert(entries: List<CompressedEntry>)

    /** Rows whose indexed file still has the size and `date_modified` recorded; an edited photo loses its mark (§6). */
    @Query(
        "SELECT c.* FROM compressed c JOIN media_index m ON m.media_id = c.media_id " +
            "AND m.date_modified = c.date_modified AND m.size = c.size",
    )
    fun valid(): List<CompressedEntry>

    /** Photo to the other half of its pair, for the pairs with both halves still marked. */
    @Transaction
    fun pairs(): Map<Long, Long> {
        val rows = valid().associateBy { it.mediaId }
        return rows.values.filter { it.pairId in rows }.associate { it.mediaId to it.pairId }
    }
}
