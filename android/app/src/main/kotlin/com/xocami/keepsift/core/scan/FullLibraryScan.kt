package com.xocami.keepsift.core.scan

import android.content.Context
import android.os.CancellationSignal
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.db.ScanSummaryEntry
import com.xocami.keepsift.core.duplicate.ExactGroupFinder
import com.xocami.keepsift.core.duplicate.MAX_HAMMING
import com.xocami.keepsift.core.duplicate.SimilarGroupFinder
import com.xocami.keepsift.core.duplicate.ThumbnailHasher
import com.xocami.keepsift.core.index.MediaIndexer
import com.xocami.keepsift.core.db.GroupType as StoredGroupType

/**
 * The full-library scan: index, exact groups, a thumbnail for every comparable photo, every pair of
 * them, keepers, then the stored result (§4, §5.3). It finds exact and similar groups and replaces
 * every stored group, burst groups included, so no photo is in two groups.
 */
class FullLibraryScan(
    private val db: KeepSiftDatabase,
    private val refreshIndex: (cancel: CancellationSignal, onProgress: (done: Int, total: Int) -> Unit) -> Map<MediaKind, Int>,
    private val exact: ExactGroupFinder,
    private val hasher: ThumbnailHasher,
    private val now: () -> Long = System::currentTimeMillis,
) {
    private val similar = SimilarGroupFinder(db)

    constructor(context: Context, db: KeepSiftDatabase) : this(
        db,
        MediaIndexer(context, db)::refresh,
        ExactGroupFinder(context, db),
        ThumbnailHasher(context, db),
    )

    /**
     * Blocking; call off the main thread. Throws `OperationCanceledException` on [cancel] and
     * `SecurityException` without photo access; either way the stored result stays as it was.
     */
    fun run(
        cancel: CancellationSignal,
        maxHamming: Int = MAX_HAMMING,
        onProgress: (stage: ScanStage, done: Int, total: Int) -> Unit,
    ): ScanResult {
        val indexSkipped = refreshIndex(cancel) { done, total -> onProgress(ScanStage.INDEXING, done, total) }
        val exactGroups = exact.find(
            cancel,
            onQuickHash = { done, total -> onProgress(ScanStage.QUICK_HASH, done, total) },
            onFullHash = { done, total -> onProgress(ScanStage.FULL_HASH, done, total) },
        )
        val images = db.mediaIndex().all().filter { it.kind == MediaKind.IMAGE }.associateBy { it.mediaId }
        val candidates = similarCandidates(images.values, exactGroups)
        val thumbnailSkipped = hasher.hash(candidates, cancel) { done, total -> onProgress(ScanStage.ANALYZE, done, total) }
        val found = similar.find(candidates, cancel, maxHamming) { done, total -> onProgress(ScanStage.COMPARE, done, total) }
        cancel.throwIfCanceled()

        val sharpness = db.hashCache().valid(HASH_VERSION).associate { it.mediaId to it.sharpness }
        val groups = scanGroups(exactGroups.groups, found, images, sharpness, StoredGroupType.SIMILAR)
        val skipped = (indexSkipped[MediaKind.IMAGE] ?: 0) + (exactGroups.skipped + thumbnailSkipped).size
        db.dupGroups().saveScan(groups, ScanSummaryEntry(completedAt = now(), scannedCount = images.size, skippedCount = skipped))
        return checkNotNull(storedResult(db))
    }
}
