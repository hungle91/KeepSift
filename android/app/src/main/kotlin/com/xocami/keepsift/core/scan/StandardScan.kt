package com.xocami.keepsift.core.scan

import android.content.Context
import android.os.CancellationSignal
import com.xocami.keepsift.core.DupGroup
import com.xocami.keepsift.core.GroupType
import com.xocami.keepsift.core.ScanResult
import com.xocami.keepsift.core.ScanStage
import com.xocami.keepsift.core.db.DupGroupEntry
import com.xocami.keepsift.core.db.HASH_VERSION
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.db.MediaEntry
import com.xocami.keepsift.core.db.MediaKind
import com.xocami.keepsift.core.db.ScanSummaryEntry
import com.xocami.keepsift.core.duplicate.BURST_WINDOW_MS
import com.xocami.keepsift.core.duplicate.MAX_HAMMING
import com.xocami.keepsift.core.duplicate.BurstGroupFinder
import com.xocami.keepsift.core.duplicate.ExactGroupFinder
import com.xocami.keepsift.core.duplicate.ExactGroups
import com.xocami.keepsift.core.duplicate.GroupMember
import com.xocami.keepsift.core.duplicate.ThumbnailHasher
import com.xocami.keepsift.core.duplicate.recommend
import com.xocami.keepsift.core.index.MediaIndexer
import com.xocami.keepsift.core.db.GroupType as StoredGroupType

/** The standard scan: index, exact groups, burst groups, keepers, then the stored result (§4, §5.3). */
class StandardScan(
    private val db: KeepSiftDatabase,
    private val refreshIndex: (cancel: CancellationSignal, onProgress: (done: Int, total: Int) -> Unit) -> Map<MediaKind, Int>,
    private val exact: ExactGroupFinder,
    private val hasher: ThumbnailHasher,
    private val now: () -> Long = System::currentTimeMillis,
) {
    private val burst = BurstGroupFinder(db)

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
        val candidates = burstCandidates(images.values, exactGroups)
        val thumbnailSkipped = hasher.hash(candidates, cancel) { done, total -> onProgress(ScanStage.BURST, done, total) }
        val bursts = burst.find(candidates, maxHamming)
        cancel.throwIfCanceled()

        val sharpness = db.hashCache().valid(HASH_VERSION).associate { it.mediaId to it.sharpness }
        val groups = scanGroups(exactGroups.groups, bursts, images, sharpness)
        // Photos only, like scannedCount: the standard scan does not look at videos.
        val skipped = (indexSkipped[MediaKind.IMAGE] ?: 0) + (exactGroups.skipped + thumbnailSkipped).size
        db.dupGroups().saveScan(groups, ScanSummaryEntry(completedAt = now(), scannedCount = images.size, skippedCount = skipped))
        return checkNotNull(storedResult(db))
    }
}

/**
 * Photos a burst could include (§5.3 stage 2 step 1, 3): the [similarCandidates] that are dated and
 * have another such photo at most [BURST_WINDOW_MS] away. Any other photo could not join a burst, so
 * it needs no thumbnail.
 */
internal fun burstCandidates(images: Collection<MediaEntry>, exact: ExactGroups): List<Long> {
    val dated = similarPhotos(images, exact)
        .mapNotNull { photo -> photo.dateTaken?.let { it to photo.mediaId } }
        .sortedBy { it.first }
    return dated.filterIndexed { i, (taken, _) ->
        i > 0 && taken - dated[i - 1].first <= BURST_WINDOW_MS ||
            i < dated.lastIndex && dated[i + 1].first - taken <= BURST_WINDOW_MS
    }.map { it.second }
}

/**
 * Photos the full-library scan compares (§5.3 stage 2 step 1): not a screenshot, of known size, not
 * skipped by stage 1, one representative (the smallest id) per exact group. Dated or not.
 */
internal fun similarCandidates(images: Collection<MediaEntry>, exact: ExactGroups): List<Long> =
    similarPhotos(images, exact).map { it.mediaId }

private fun similarPhotos(images: Collection<MediaEntry>, exact: ExactGroups): List<MediaEntry> {
    val copies = exact.groups.flatMapTo(HashSet()) { it.drop(1) }
    return images.filter {
        !it.isScreenshot && it.width > 0 && it.height > 0 && it.mediaId !in copies && it.mediaId !in exact.skipped
    }
}

/**
 * Keeper groups, largest reclaimable first. An exact group whose representative is in a [found] group
 * (burst or similar, as [type] says) joins it, its copies sharing the representative's sharpness, so no
 * item is in two groups. A photo that left [images] during the scan, such as one deleted from the
 * trash, is left out of its group.
 */
internal fun scanGroups(
    exactFound: List<List<Long>>,
    found: List<List<Long>>,
    images: Map<Long, MediaEntry>,
    sharpness: Map<Long, Double?>,
    type: StoredGroupType = StoredGroupType.BURST,
): List<DupGroupEntry> {
    val exact = exactFound.map { ids -> ids.filter(images::containsKey) }.filter { it.size >= 2 }
    val exactByRepresentative = exact.associateBy { it.first() }
    val joined = mutableSetOf<Long>()
    val foundGroups = found.map { group ->
        val members = group.flatMap { id ->
            val copies = exactByRepresentative[id]?.also { joined += id } ?: listOf(id)
            copies.map { GroupMember(images.getValue(it), sharpness[id]) }
        }
        group(type, members)
    }
    val exactGroups = exact.filter { it.first() !in joined }
        .map { ids -> group(StoredGroupType.EXACT, ids.map { GroupMember(images.getValue(it), null) }) }
    return (exactGroups + foundGroups)
        .sortedWith(compareByDescending<DupGroupEntry> { it.bytesReclaimable }.thenBy { it.memberIds.first() })
}

private fun group(type: StoredGroupType, members: List<GroupMember>): DupGroupEntry {
    val pick = recommend(type, members)
    return DupGroupEntry(
        type = type,
        memberIds = members.map { it.entry.mediaId }.sorted(),
        keepId = pick.keepId,
        reasonCode = pick.reason.code,
        reasonParams = pick.reasonParams,
        bytesReclaimable = members.filter { it.entry.mediaId != pick.keepId }.sumOf { it.entry.size },
    )
}

/** The last finished scan, or null if none has finished; groups with a member gone from the index are left out. */
fun storedResult(db: KeepSiftDatabase): ScanResult? = db.runInTransaction<ScanResult?> {
    val summary = db.dupGroups().summary() ?: return@runInTransaction null
    val indexed = db.mediaIndex().all().mapTo(HashSet(), MediaEntry::mediaId)
    val groups = db.dupGroups().all().filter { indexed.containsAll(it.memberIds) }.map { it.toBridge() }
    ScanResult(
        groups = groups,
        bytesReclaimable = groups.sumOf { it.bytesReclaimable },
        scannedCount = summary.scannedCount.toLong(),
        skippedCount = summary.skippedCount.toLong(),
    )
}

private fun DupGroupEntry.toBridge() = DupGroup(
    groupId = groupId,
    type = when (type) {
        StoredGroupType.EXACT -> GroupType.EXACT
        StoredGroupType.BURST -> GroupType.BURST
        StoredGroupType.SIMILAR -> GroupType.SIMILAR
    },
    memberIds = memberIds,
    keepId = keepId,
    reasonCode = reasonCode,
    reasonParams = reasonParams,
    bytesReclaimable = bytesReclaimable,
)
