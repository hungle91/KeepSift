package com.xocami.keepsift.core.db

import android.content.Context
import androidx.room.AutoMigration
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase
import androidx.room.TypeConverter
import androidx.room.TypeConverters
import org.json.JSONObject
import java.io.File

class Converters {
    @TypeConverter
    fun fromIds(ids: List<Long>): String = ids.joinToString(",")

    @TypeConverter
    fun toIds(value: String): List<Long> = if (value.isEmpty()) emptyList() else value.split(",").map(String::toLong)

    @TypeConverter
    fun fromParams(params: Map<String, String>): String = JSONObject(params).toString()

    @TypeConverter
    fun toParams(value: String): Map<String, String> {
        val json = JSONObject(value)
        return json.keys().asSequence().associateWith(json::getString)
    }
}

@Database(
    entities = [MediaEntry::class, HashEntry::class, DupGroupEntry::class, ScanSummaryEntry::class, CleanupEntry::class, CompressedEntry::class],
    version = 4,
    autoMigrations = [AutoMigration(from = 1, to = 2), AutoMigration(from = 2, to = 3), AutoMigration(from = 3, to = 4)],
)
@TypeConverters(Converters::class)
abstract class KeepSiftDatabase : RoomDatabase() {
    abstract fun mediaIndex(): MediaIndexDao

    abstract fun hashCache(): HashCacheDao

    abstract fun dupGroups(): DupGroupDao

    abstract fun cleanupLog(): CleanupLogDao

    abstract fun compressed(): CompressedDao

    companion object {
        @Volatile
        private var shared: KeepSiftDatabase? = null

        /** The one instance of the process, shared by the scan and the bridge. */
        fun get(context: Context): KeepSiftDatabase = shared ?: synchronized(this) {
            shared ?: open(context).also { shared = it }
        }

        /** Call once per process and share the instance. */
        private fun open(context: Context): KeepSiftDatabase = Room.databaseBuilder(
            context.applicationContext,
            KeepSiftDatabase::class.java,
            // Outside Auto Backup: hashes must never leave the device (§9).
            File(context.noBackupFilesDir, "keepsift.db").absolutePath,
        ).build()
    }
}
