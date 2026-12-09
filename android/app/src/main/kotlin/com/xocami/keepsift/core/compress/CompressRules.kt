package com.xocami.keepsift.core.compress

import android.media.ExifInterface
import com.xocami.keepsift.core.CompressLevel
import com.xocami.keepsift.core.CompressedPair
import kotlin.math.sqrt

internal data class Dimensions(val width: Int, val height: Int)

private const val MAX_PIXELS = 50_000_000.0
private const val SAMPLE_COUNT = 5

private fun maxEdge(level: CompressLevel): Int? = when (level) {
    CompressLevel.SAFE -> null
    CompressLevel.BALANCED -> 3072
    CompressLevel.MAX -> 2048
}

/** What the photo is decoded to at [level] (§5.5): never larger, at most 50 MP. */
internal fun targetSize(width: Int, height: Int, level: CompressLevel): Dimensions {
    var scale = 1.0
    maxEdge(level)?.let { edge -> maxOf(width, height).takeIf { it > edge }?.let { scale = edge.toDouble() / it } }
    val pixels = width.toDouble() * height
    if (pixels * scale * scale > MAX_PIXELS) scale = sqrt(MAX_PIXELS / pixels)
    if (scale >= 1.0) return Dimensions(width, height)
    // The epsilon keeps 4000 × 0.768 at 3072 when the product lands just under it.
    fun scaled(side: Int) = maxOf(1, (side * scale + 1e-6).toInt())
    return Dimensions(scaled(width), scaled(height))
}

internal fun quality(level: CompressLevel): Int = when (level) {
    CompressLevel.SAFE -> 90
    CompressLevel.BALANCED -> 85
    CompressLevel.MAX -> 75
}

/** A copy over 90% of its original is not worth writing (§5.5). */
internal fun hasGain(originalBytes: Long, copyBytes: Long): Boolean = copyBytes * 10 <= originalBytes * 9

/** An original of the estimate and the copy it would give. */
internal data class Sample(val originalBytes: Long, val copyBytes: Long)

/** Ids of at most five photos of [sizes] (bytes by id), spread evenly from the smallest to the largest. */
internal fun samples(sizes: Map<Long, Long>): List<Long> {
    val bySize = sizes.entries.sortedWith(compareBy({ it.value }, { it.key })).map { it.key }
    if (bySize.size <= SAMPLE_COUNT) return bySize
    return (0 until SAMPLE_COUNT).map { i -> bySize[Math.round(i * (bySize.size - 1) / (SAMPLE_COUNT - 1.0)).toInt()] }
}

/** [bytesBefore] scaled by what the [samples] saved; a copy with no gain saves nothing. */
internal fun estimateAfter(bytesBefore: Long, samples: List<Sample>): Long {
    val before = samples.sumOf { it.originalBytes }
    if (before == 0L) return bytesBefore
    val after = samples.sumOf { if (hasGain(it.originalBytes, it.copyBytes)) it.copyBytes else it.originalBytes }
    return Math.round(bytesBefore * (after.toDouble() / before))
}

/**
 * Every tag [ExifInterface] knows, but those describing the pixels of the original, which the copy
 * re-encodes: its orientation (already applied by `ImageDecoder`), size, strips and thumbnail; raw-format
 * tags; XMP, which can describe a motion photo or a gain map the copy does not have; and the maker note,
 * whose binary offsets a copy breaks.
 */
internal val COPIED_EXIF_TAGS: List<String> = run {
    val dropped = setOf(
        ExifInterface.TAG_ORIENTATION,
        ExifInterface.TAG_IMAGE_WIDTH,
        ExifInterface.TAG_IMAGE_LENGTH,
        ExifInterface.TAG_PIXEL_X_DIMENSION,
        ExifInterface.TAG_PIXEL_Y_DIMENSION,
        ExifInterface.TAG_BITS_PER_SAMPLE,
        ExifInterface.TAG_COMPRESSION,
        ExifInterface.TAG_PHOTOMETRIC_INTERPRETATION,
        ExifInterface.TAG_SAMPLES_PER_PIXEL,
        ExifInterface.TAG_PLANAR_CONFIGURATION,
        ExifInterface.TAG_Y_CB_CR_SUB_SAMPLING,
        ExifInterface.TAG_Y_CB_CR_POSITIONING,
        ExifInterface.TAG_STRIP_OFFSETS,
        ExifInterface.TAG_STRIP_BYTE_COUNTS,
        ExifInterface.TAG_ROWS_PER_STRIP,
        ExifInterface.TAG_JPEG_INTERCHANGE_FORMAT,
        ExifInterface.TAG_JPEG_INTERCHANGE_FORMAT_LENGTH,
        ExifInterface.TAG_NEW_SUBFILE_TYPE,
        ExifInterface.TAG_SUBFILE_TYPE,
        ExifInterface.TAG_DEFAULT_CROP_SIZE,
        ExifInterface.TAG_DNG_VERSION,
        ExifInterface.TAG_XMP,
        ExifInterface.TAG_MAKER_NOTE,
    )
    ExifInterface::class.java.fields
        .filter { it.name.startsWith("TAG_") && it.type == String::class.java }
        .map { it.get(null) as String }
        .filter { tag -> tag !in dropped && !tag.startsWith("Thumbnail") && !tag.startsWith("ORF") && !tag.startsWith("RW2") }
        .distinct()
}

private val MOTION_PHOTO = Regex("""(MotionPhoto|MicroVideo)(="|>)\s*1""")

/** Google and Samsung mark a motion photo in its XMP; recompressing it would drop the video. */
internal fun isMotionPhoto(xmp: String?): Boolean = xmp != null && MOTION_PHOTO.containsMatchIn(xmp)

/** Size and date of a photo MediaStore lists, neither pending nor trashed. */
internal data class Seen(val size: Long, val dateModified: Long)

/**
 * Originals of [pairs] that may go to the trash (§5.5): the copy and the original are both listed in [seen] with the
 * size and date the run recorded, so neither changed since and the copy is fully written.
 */
internal fun originalsStillPaired(pairs: List<CompressedPair>, seen: Map<Long, Seen>): List<Long> = pairs.filter {
    it.copyDateModified != 0L &&
        seen[it.copyId] == Seen(it.copySize, it.copyDateModified) &&
        seen[it.originalId] == Seen(it.originalSize, it.originalDateModified)
}.map { it.originalId }
