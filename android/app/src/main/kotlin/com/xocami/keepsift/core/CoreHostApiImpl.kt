package com.xocami.keepsift.core

import android.content.Context
import com.xocami.keepsift.core.stats.StorageStatsProvider
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

class CoreHostApiImpl(context: Context) : CoreHostApi {
    private val stats = StorageStatsProvider(context)

    // Pigeon calls on the main thread; the provider blocks.
    override suspend fun getStorageSummary(): StorageSummary = withContext(Dispatchers.IO) { stats.summary() }

    override fun startScan(mode: ScanMode) = unimplemented()

    override fun cancelScan() = unimplemented()

    override suspend fun trash(mediaIds: List<Long>): Boolean = unimplemented()

    override suspend fun restore(mediaIds: List<Long>): Boolean = unimplemented()

    override suspend fun deletePermanently(mediaIds: List<Long>): Boolean = unimplemented()

    private fun unimplemented(): Nothing = throw FlutterError("unimplemented", "Not implemented yet", null)
}
