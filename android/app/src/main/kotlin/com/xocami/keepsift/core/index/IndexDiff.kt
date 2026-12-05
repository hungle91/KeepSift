package com.xocami.keepsift.core.index

import com.xocami.keepsift.core.db.MediaEntry

data class IndexDiff(val upserts: List<MediaEntry>, val removedIds: List<Long>)

/**
 * Compares whole rows, not only `(media_id, date_modified, size)`: a favorite or album change may
 * keep `date_modified`, and a stale `is_favorite` would let the Recommender pick a favorite (§5.1).
 */
fun diff(current: List<MediaEntry>, stored: List<MediaEntry>): IndexDiff {
    val old = stored.associateBy { it.mediaId }
    val ids = current.mapTo(HashSet()) { it.mediaId }
    return IndexDiff(
        upserts = current.filter { old[it.mediaId] != it },
        removedIds = stored.map { it.mediaId }.filterNot(ids::contains),
    )
}
