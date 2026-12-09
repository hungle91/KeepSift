package com.xocami.keepsift.core.db

import androidx.room.ColumnInfo
import androidx.room.Entity
import androidx.room.PrimaryKey

enum class MediaKind { IMAGE, VIDEO, AUDIO }

enum class GroupType { EXACT, BURST, SIMILAR }

enum class CleanupAction { TRASH, DELETE_PERMANENTLY, RESTORE }

@Entity(tableName = "media_index")
data class MediaEntry(
    @PrimaryKey @ColumnInfo(name = "media_id") val mediaId: Long,
    val kind: MediaKind,
    val size: Long,
    val width: Int,
    val height: Int,
    @ColumnInfo(name = "date_taken") val dateTaken: Long?,
    @ColumnInfo(name = "date_modified") val dateModified: Long,
    val bucket: String?,
    @ColumnInfo(name = "relative_path") val relativePath: String?,
    @ColumnInfo(name = "is_favorite") val isFavorite: Boolean,
    @ColumnInfo(name = "is_screenshot") val isScreenshot: Boolean,
)

/**
 * Bump when any hash in `hash_cache` changes how it is computed, such as `dHash`. The version covers
 * the whole row, so every hash of an older row is recomputed (§6).
 */
const val HASH_VERSION = 1

/** Each hash is null until the stage that needs it has run. */
@Entity(tableName = "hash_cache")
data class HashEntry(
    @PrimaryKey @ColumnInfo(name = "media_id") val mediaId: Long,
    @ColumnInfo(name = "sha1_quick") val sha1Quick: String?,
    @ColumnInfo(name = "sha1_full") val sha1Full: String?,
    val dhash: Long?,
    val sharpness: Double?,
    val brightness: Double?,
    /** [dateModified] and [size] of the file that was hashed, not of the file now. */
    @ColumnInfo(name = "date_modified") val dateModified: Long,
    val size: Long,
    @ColumnInfo(name = "hash_version") val hashVersion: Int,
    @ColumnInfo(name = "computed_at") val computedAt: Long,
)

/** A `hash_cache` row for this indexed file with no hash yet; each stage fills its own columns (§6). */
fun MediaEntry.blankHashes() = HashEntry(
    mediaId = mediaId,
    sha1Quick = null,
    sha1Full = null,
    dhash = null,
    sharpness = null,
    brightness = null,
    dateModified = dateModified,
    size = size,
    hashVersion = HASH_VERSION,
    computedAt = 0,
)

@Entity(tableName = "dup_group")
data class DupGroupEntry(
    @PrimaryKey(autoGenerate = true) @ColumnInfo(name = "group_id") val groupId: Long = 0,
    val type: GroupType,
    @ColumnInfo(name = "member_ids") val memberIds: List<Long>,
    @ColumnInfo(name = "keep_id") val keepId: Long,
    @ColumnInfo(name = "reason_code") val reasonCode: String,
    @ColumnInfo(name = "reason_params") val reasonParams: Map<String, String>,
    @ColumnInfo(name = "bytes_reclaimable") val bytesReclaimable: Long,
)

/** The one row describing the last finished scan; with `dup_group` it is that scan's result. */
@Entity(tableName = "scan_summary")
data class ScanSummaryEntry(
    @PrimaryKey val id: Int = 0,
    @ColumnInfo(name = "completed_at") val completedAt: Long,
    @ColumnInfo(name = "scanned_count") val scannedCount: Int,
    @ColumnInfo(name = "skipped_count") val skippedCount: Int,
)

/**
 * One half of a compressed pair: the original or its copy, [pairId] being the other half (§6). The mark
 * counts only while the indexed file still has this [size] and [dateModified].
 */
@Entity(tableName = "compressed")
data class CompressedEntry(
    @PrimaryKey @ColumnInfo(name = "media_id") val mediaId: Long,
    @ColumnInfo(name = "pair_id") val pairId: Long,
    val size: Long,
    @ColumnInfo(name = "date_modified") val dateModified: Long,
    val ts: Long,
)

@Entity(tableName = "cleanup_log")
data class CleanupEntry(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val ts: Long,
    val action: CleanupAction,
    val count: Int,
    val bytes: Long,
)
