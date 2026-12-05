package com.xocami.keepsift.core.stats

import android.Manifest
import android.app.Application
import android.app.usage.StorageStatsManager
import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri
import android.os.storage.StorageManager
import android.provider.MediaStore
import android.provider.MediaStore.MediaColumns
import androidx.test.core.app.ApplicationProvider
import com.xocami.keepsift.core.StorageSummary
import org.junit.Assert.assertEquals
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config

// Robolectric needs Java 21 from SDK 36 on; CI runs 17.
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [34])
class StorageStatsProviderTest {
    private val app = ApplicationProvider.getApplicationContext<Application>()

    @Before
    fun setUp() {
        shadowOf(app.getSystemService(StorageStatsManager::class.java))
            .setStorageDeviceFreeAndTotalBytes(StorageManager.UUID_DEFAULT, 400, 1000)
        Robolectric.setupContentProvider(FakeMediaStore::class.java, MediaStore.AUTHORITY)
        FakeMediaStore.sizes = mapOf(
            "images" to listOf(10L, 20L, null),
            "video" to listOf(3_000_000_000, 100L),
            "audio" to listOf(7L),
        )
        FakeMediaStore.queried.clear()
    }

    @Test
    fun sumsEachCategoryWithoutAnySpecialPermission() {
        assertEquals(
            StorageSummary(1000, 400, 30, 3_000_000_100, null),
            StorageStatsProvider(app).summary(),
        )
        assertEquals(listOf("images", "video"), FakeMediaStore.queried)
    }

    @Test
    fun sumsAudioOnceItIsGranted() {
        shadowOf(app).grantPermissions(Manifest.permission.READ_MEDIA_AUDIO)

        assertEquals(7L, StorageStatsProvider(app).summary().audioBytes)
    }

    @Test
    @Config(sdk = [30])
    fun beforeAndroid13StorageAccessCoversAudio() {
        shadowOf(app).grantPermissions(Manifest.permission.READ_EXTERNAL_STORAGE)

        assertEquals(7L, StorageStatsProvider(app).summary().audioBytes)
    }

    class FakeMediaStore : ContentProvider() {
        override fun onCreate() = true

        override fun query(uri: Uri, p: Array<String>?, s: String?, a: Array<String>?, o: String?): Cursor {
            assertEquals(MediaStore.VOLUME_EXTERNAL_PRIMARY, uri.pathSegments[0])
            queried += uri.pathSegments[1]
            return MatrixCursor(arrayOf(MediaColumns.SIZE)).apply {
                sizes.getValue(uri.pathSegments[1]).forEach { addRow(arrayOf<Any?>(it)) }
            }
        }

        override fun getType(uri: Uri) = null
        override fun insert(uri: Uri, values: ContentValues?) = null
        override fun delete(uri: Uri, s: String?, a: Array<String>?) = 0
        override fun update(uri: Uri, v: ContentValues?, s: String?, a: Array<String>?) = 0

        companion object {
            var sizes = emptyMap<String, List<Long?>>()
            val queried = mutableListOf<String>()
        }
    }
}
