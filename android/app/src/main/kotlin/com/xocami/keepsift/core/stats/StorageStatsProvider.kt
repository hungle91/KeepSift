package com.xocami.keepsift.core.stats

import android.app.usage.StorageStatsManager
import android.content.Context
import android.net.Uri
import android.os.storage.StorageManager
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import com.xocami.keepsift.core.StorageSummary
import com.xocami.keepsift.core.index.VOLUME
import com.xocami.keepsift.core.index.hasAudioAccess

class StorageStatsProvider(private val context: Context) {
    /** Blocking; call off the main thread (§5.2). */
    fun summary(): StorageSummary {
        val stats = context.getSystemService(StorageStatsManager::class.java)
        return StorageSummary(
            totalBytes = stats.getTotalBytes(StorageManager.UUID_DEFAULT),
            freeBytes = stats.getFreeBytes(StorageManager.UUID_DEFAULT),
            // Without photo and video access these cover only what MediaStore shows this app.
            imageBytes = sizeSum(MediaStore.Images.Media.getContentUri(VOLUME)),
            videoBytes = sizeSum(MediaStore.Video.Media.getContentUri(VOLUME)),
            audioBytes = if (context.hasAudioAccess()) sizeSum(MediaStore.Audio.Media.getContentUri(VOLUME)) else null,
        )
    }

    // Summed from MediaStore, not `media_index`: the index holds audio only once the user opens it.
    private fun sizeSum(collection: Uri): Long {
        val cursor = context.contentResolver.query(collection, arrayOf(MediaColumns.SIZE), null, null, null)
            ?: throw IllegalStateException("MediaStore query returned null for $collection")
        return cursor.use {
            var sum = 0L
            while (it.moveToNext()) sum += it.getLong(0).coerceAtLeast(0)
            sum
        }
    }
}
