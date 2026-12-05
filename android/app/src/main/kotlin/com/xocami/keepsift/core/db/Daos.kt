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
    @Query("SELECT * FROM dup_group ORDER BY bytes_reclaimable DESC")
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
}

@Dao
interface CleanupLogDao {
    @Insert
    fun insert(entry: CleanupEntry)

    @Query("SELECT * FROM cleanup_log ORDER BY ts DESC, id DESC")
    fun all(): List<CleanupEntry>
}
