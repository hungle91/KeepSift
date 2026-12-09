package com.xocami.keepsift.core

import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import com.xocami.keepsift.core.action.ActionExecutor
import com.xocami.keepsift.core.compress.CompressEngine
import com.xocami.keepsift.core.compress.Compressor
import com.xocami.keepsift.core.db.KeepSiftDatabase
import com.xocami.keepsift.core.index.MediaItems
import com.xocami.keepsift.core.index.uriOf
import com.xocami.keepsift.core.locale.AppLocale
import com.xocami.keepsift.core.scan.Scanner
import com.xocami.keepsift.core.stats.StorageStatsProvider
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.IOException

class CoreHostApiImpl(
    private val context: Context,
    private val scanner: Scanner,
    private val actions: ActionExecutor,
    private val compressor: Compressor,
    private val takeOpenRequest: () -> Boolean,
    private val takeOpenCompress: () -> Boolean,
) : CoreHostApi {
    private val stats = StorageStatsProvider(context)
    private val media = MediaItems(KeepSiftDatabase.get(context), context.contentResolver)
    private val compressEngine = CompressEngine(
        context,
        alreadyCompressed = { KeepSiftDatabase.get(context).compressed().valid().mapTo(HashSet()) { it.mediaId } },
    )

    // Pigeon calls on the main thread; the provider blocks.
    override suspend fun getStorageSummary(): StorageSummary = withContext(Dispatchers.IO) { stats.summary() }

    override fun startScan(mode: ScanMode, maxHamming: Long) = scanner.start(mode, maxHamming.toInt())

    override fun cancelScan() = scanner.cancel()

    override fun takeOpenScanRequest() = takeOpenRequest() && scanner.isRunning

    override suspend fun lastResult(): ScanResult? = withContext(Dispatchers.IO) { scanner.lastResult() }

    override suspend fun mediaItems(ids: List<Long>): List<MediaItem> = withContext(Dispatchers.IO) { media.items(ids) }

    override suspend fun categoryPage(kind: CategoryKind, afterSize: Long?, afterId: Long?, limit: Long): CategoryPage =
        withContext(Dispatchers.IO) { media.categoryPage(kind, afterSize, afterId, limit.toInt()) }

    override fun openMedia(mediaId: Long, kind: CategoryKind): Boolean {
        val uri = uriOf(mediaId, kind)
        val view = Intent(Intent.ACTION_VIEW)
            .setDataAndType(uri, context.contentResolver.getType(uri))
            .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
        return try {
            context.startActivity(view)
            true
        } catch (e: ActivityNotFoundException) {
            false
        }
    }

    override suspend fun thumbnail(mediaId: Long, size: Long, video: Boolean): ByteArray? =
        withContext(Dispatchers.IO) { media.thumbnail(mediaId, size.toInt(), video) }

    override suspend fun trashItems(): List<TrashItem> = withContext(Dispatchers.IO) { media.trash() }

    override suspend fun cleanupHistory(): CleanupHistory = withContext(Dispatchers.IO) { readHistory(KeepSiftDatabase.get(context)) }

    override suspend fun trash(mediaIds: List<Long>): CleanupOutcome? = actions.trash(mediaIds)

    override suspend fun restore(mediaIds: List<Long>): CleanupOutcome? = actions.restore(mediaIds)

    override suspend fun deletePermanently(mediaIds: List<Long>): CleanupOutcome? = actions.delete(mediaIds)

    override fun appLocale(): String? = AppLocale.get(context)

    override fun setAppLocale(tag: String?) = AppLocale.set(context, tag)

    override fun appVersion(): String =
        context.packageManager.getPackageInfo(context.packageName, 0).let { "${it.versionName ?: "?"} (${it.longVersionCode})" }

    override suspend fun compressCandidates(afterSize: Long?, afterId: Long?, limit: Long): CompressPage =
        withContext(Dispatchers.IO) { compressEngine.candidates(afterSize, afterId, limit.toInt()) }

    override suspend fun compressedItems(afterId: Long?, limit: Long): List<MediaItem> =
        withContext(Dispatchers.IO) { media.compressedItems(afterId, limit.toInt()) }

    override suspend fun compressEstimate(ids: List<Long>, level: CompressLevel): CompressEstimate = withContext(Dispatchers.IO) {
        try {
            compressEngine.estimate(ids, level)
        } catch (e: IOException) {
            throw FlutterError("unreadable", e.message, null)
        }
    }

    override fun startCompress(ids: List<Long>, level: CompressLevel) = compressor.start(ids, level)

    override fun cancelCompress() = compressor.cancel()

    override fun takeOpenCompressRequest() = takeOpenCompress() && compressor.isRunning

    override suspend fun compressedOriginals(pairs: List<CompressedPair>): List<Long> =
        withContext(Dispatchers.IO) { compressEngine.originalsStillPaired(pairs) }
}
