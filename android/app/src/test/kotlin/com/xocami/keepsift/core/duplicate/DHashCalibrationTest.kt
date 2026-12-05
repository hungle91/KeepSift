package com.xocami.keepsift.core.duplicate

import java.awt.RenderingHints
import java.awt.image.BufferedImage
import java.io.File
import java.util.Locale
import javax.imageio.ImageIO
import kotlin.math.abs
import kotlin.math.max
import kotlin.math.roundToInt
import org.junit.Assert.assertEquals
import org.junit.Assume.assumeTrue
import org.junit.Test

/**
 * Measures dHash precision/recall and thumbnail brightness on the photo set of tool/gen_testset.dart
 * (§11 items 1–2) and writes the tables of docs/DHASH_CALIBRATION.md to build/app/reports/dhash-calibration.md.
 * -Pdataset is one set or a folder of sets, one per seed.
 */
class DHashCalibrationTest {
    private class Image(
        val file: String,
        val landscape: Boolean,
        val group: String,
        val variant: String,
        val takenAt: Long,
        val hash: Long,
        val brightness: Double,
    )

    private enum class Positive { RESIZED, REQUALITY, CROPPED, BRIGHTNESS, BURST, SCREENSHOT_NEAR, VARIANT_PAIR, ROTATED }

    private enum class Negative(val hard: Boolean) {
        SAME_APP(true),
        DARK_SAME_ROOM(true),
        DARK_OTHER_ROOM(true),
        SAME_OUTING(false),
        OTHER(false),
    }

    private class Window(val millis: Long, val label: String)

    private class Run(val name: String, val images: Int, val pairs: Int, val dark: List<Double>, val others: List<Double>) {
        val positives = IntArray(Positive.entries.size)
        val truePositives = Array(WINDOWS.size) { Array(THRESHOLDS) { IntArray(Positive.entries.size) } }
        val falsePositives = Array(WINDOWS.size) { Array(THRESHOLDS) { IntArray(Negative.entries.size) } }

        fun counted() = positives.sum() - positives[Positive.ROTATED.ordinal]
        fun tp(w: Int, t: Int) = truePositives[w][t].sum() - truePositives[w][t][Positive.ROTATED.ordinal]
        fun fp(w: Int, t: Int, hardToo: Boolean = true) =
            Negative.entries.filter { hardToo || !it.hard }.sumOf { falsePositives[w][t][it.ordinal] }
        fun hardFp(w: Int, t: Int) = fp(w, t) - fp(w, t, hardToo = false)

        // No predicted pair means no false positive.
        fun precision(w: Int, t: Int, hardToo: Boolean = true) =
            (tp(w, t) + fp(w, t, hardToo)).let { if (it == 0) 1.0 else tp(w, t).toDouble() / it }
        fun recall(w: Int, t: Int) = tp(w, t).toDouble() / counted()
        fun recall(w: Int, t: Int, kind: Positive) =
            truePositives[w][t][kind.ordinal].toDouble() / positives[kind.ordinal]
    }

    @Test
    fun calibrate() {
        val dataset = System.getProperty("dataset")
        assumeTrue("needs -Pdataset=<dir>", dataset != null)
        val root = File(dataset!!)
        val sets =
            if (File(root, "images.csv").exists()) listOf(root)
            else root.listFiles { f -> File(f, "images.csv").exists() }.orEmpty().sortedBy { it.name }
        check(sets.isNotEmpty()) { "no images.csv in $root or its folders" }

        val report = render(sets.map(::measure))
        val out = File(System.getProperty("reportDir"), "dhash-calibration.md")
        out.parentFile.mkdirs()
        out.writeText(report)
        println(report)
        println("Written to $out")
    }

    private fun measure(dir: File): Run {
        val images =
            rows(File(dir, "images.csv")).map { line ->
                val (file, width, height, group, variant, takenAt) = line.split(',')
                val thumb = thumbnailOf(File(dir, "images/$file"))
                Image(
                    file, width.toInt() > height.toInt(), group, variant, takenAt.toLong(),
                    dHash(thumb.argb, thumb.width, thumb.height), brightness(thumb.argb, thumb.width, thumb.height),
                )
            }
        val index = images.withIndex().associate { (i, image) -> image.file to i }
        val pairs = rows(File(dir, "pairs.csv"))
        assertEquals("pairs.csv must list every pair", images.size * (images.size - 1) / 2, pairs.size)

        val (dark, others) = images.partition { it.variant == "dark" }
        val run = Run(dir.name, images.size, pairs.size, dark.map { it.brightness }, others.map { it.brightness })
        for (line in pairs) {
            val (fa, fb, same) = line.split(',')
            val a = images[index.getValue(fa)]
            val b = images[index.getValue(fb)]
            val distance = hamming(a.hash, b.hash)
            val gap = abs(a.takenAt - b.takenAt)
            val positive = same == "1"
            val kind = if (positive) positiveKind(a, b).ordinal else negativeKind(a, b).ordinal
            if (positive) run.positives[kind]++
            if (a.landscape != b.landscape) continue
            for ((w, window) in WINDOWS.withIndex()) {
                if (gap > window.millis) continue
                for (t in distance until THRESHOLDS) {
                    if (positive) run.truePositives[w][t][kind]++ else run.falsePositives[w][t][kind]++
                }
            }
        }
        return run
    }

    private fun rows(csv: File) = csv.readLines().drop(1).filter { it.isNotBlank() }

    private fun positiveKind(a: Image, b: Image): Positive {
        val variants = setOf(a.variant, b.variant)
        return when {
            "rotated" in variants -> Positive.ROTATED
            variants == setOf("burst") || variants == setOf("original", "burst") -> Positive.BURST
            variants == setOf("screenshot", "screenshot_near") -> Positive.SCREENSHOT_NEAR
            "original" in variants && variants.size == 2 -> Positive.valueOf((variants - "original").single().uppercase())
            else -> Positive.VARIANT_PAIR
        }
    }

    private fun negativeKind(a: Image, b: Image): Negative {
        fun number(i: Image, prefix: String) = i.group.removePrefix(prefix).toInt()
        return when {
            a.group.startsWith("app") && a.group.substringBefore('_') == b.group.substringBefore('_') -> Negative.SAME_APP
            a.variant == "dark" && b.variant == "dark" ->
                if (number(a, "dark") / 4 == number(b, "dark") / 4) Negative.DARK_SAME_ROOM else Negative.DARK_OTHER_ROOM
            a.group.startsWith("scene") && b.group.startsWith("scene") && number(a, "scene") / 4 == number(b, "scene") / 4 ->
                Negative.SAME_OUTING
            else -> Negative.OTHER
        }
    }

    // Stands in for ContentResolver.loadThumbnail(uri, Size(256, 256)): long side 256, bilinear.
    private fun thumbnailOf(file: File): Thumbnail {
        val source = ImageIO.read(file) ?: error("cannot decode $file")
        val scale = THUMBNAIL.toDouble() / max(source.width, source.height)
        val width = (source.width * scale).roundToInt()
        val height = (source.height * scale).roundToInt()
        val thumb = BufferedImage(width, height, BufferedImage.TYPE_INT_RGB)
        thumb.createGraphics().apply {
            setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR)
            drawImage(source, 0, 0, width, height, null)
            dispose()
        }
        return Thumbnail(thumb.getRGB(0, 0, width, height, null, 0, width), width, height)
    }

    private fun render(runs: List<Run>): String = buildString {
        fun fmt(v: Double) = String.format(Locale.ROOT, "%.3f", v)
        fun mean(pick: (Run) -> Double) = runs.sumOf(pick) / runs.size
        fun row(vararg cells: Any) = appendLine(cells.joinToString(" | ", "| ", " |"))
        fun header(vararg cells: String) {
            row(*cells)
            row(*Array(cells.size) { "---" })
        }
        fun label(kind: Enum<*>) = kind.name.lowercase()
        val unlimited = WINDOWS.lastIndex
        val windowLabels = WINDOWS.map { it.label }.toTypedArray()

        appendLine("Sets: " + runs.joinToString { "${it.name} (${it.images} images, ${it.pairs} pairs, ${it.counted()} positive)" })
        appendLine()
        appendLine("### Precision and recall at W = ∞ (rotated excluded from recall)")
        appendLine()
        header(
            "T", "precision mean", "precision min", "precision min without hard negatives", "recall mean",
            *Negative.entries.map { "FP ${label(it)} max" }.toTypedArray(),
        )
        for (t in 0 until THRESHOLDS) {
            row(
                t, fmt(mean { it.precision(unlimited, t) }), fmt(runs.minOf { it.precision(unlimited, t) }),
                fmt(runs.minOf { it.precision(unlimited, t, hardToo = false) }), fmt(mean { it.recall(unlimited, t) }),
                *Negative.entries.map { k -> runs.maxOf { it.falsePositives[unlimited][t][k.ordinal] } }.toTypedArray(),
            )
        }
        appendLine()
        appendLine("### Recall by positive pair at W = ∞ (mean over sets)")
        appendLine()
        header("T", *Positive.entries.map(::label).toTypedArray())
        for (t in 0 until THRESHOLDS) {
            row(t, *Positive.entries.map { k -> fmt(mean { it.recall(unlimited, t, k) }) }.toTypedArray())
        }
        appendLine()
        appendLine("### Burst recall by W (mean over sets)")
        appendLine()
        header("T", *windowLabels)
        for (t in 0 until THRESHOLDS) {
            row(t, *WINDOWS.indices.map { w -> fmt(mean { it.recall(w, t, Positive.BURST) }) }.toTypedArray())
        }
        appendLine()
        appendLine("### Precision by W (min over sets)")
        appendLine()
        header("T", *windowLabels)
        for (t in 0 until THRESHOLDS) row(t, *WINDOWS.indices.map { w -> fmt(runs.minOf { it.precision(w, t) }) }.toTypedArray())
        appendLine()

        appendLine("### Brightness of `dark` photos and the rest (dark threshold $DARK_BRIGHTNESS)")
        appendLine()
        header("set", "dark min", "dark max", "others min", "others max", "others below threshold", "dark at or above threshold")
        for (run in runs) {
            row(
                run.name, fmt(run.dark.min()), fmt(run.dark.max()), fmt(run.others.min()), fmt(run.others.max()),
                run.others.count { it < DARK_BRIGHTNESS }, run.dark.count { it >= DARK_BRIGHTNESS },
            )
        }
        appendLine()

        fun suggestWindow(t: Int): String {
            val target = mean { it.recall(unlimited, t, Positive.BURST) } - 0.02
            return WINDOWS[WINDOWS.indices.first { w -> mean { it.recall(w, t, Positive.BURST) } >= target }].label
        }
        val best = (0 until THRESHOLDS).lastOrNull { t ->
            runs.all { it.precision(unlimited, t) >= 0.99 && it.hardFp(unlimited, t) == 0 }
        }
        if (best == null) {
            appendLine("No T reaches precision ≥ 0.99 with no hard-negative FP in every set.")
        } else {
            appendLine("Suggested: T = $best, W = ${suggestWindow(best)} (precision ≥ 0.99, no hard-negative FP in every set at W = ∞).")
        }
        val fallback = (0 until THRESHOLDS).lastOrNull { t -> runs.all { it.precision(unlimited, t, hardToo = false) >= 0.99 } }
        if (fallback == null) {
            appendLine("Even without hard negatives no T reaches precision ≥ 0.99 in every set.")
        } else {
            appendLine(
                "If hard negatives are kept out of the similar stage: T = $fallback, W = ${suggestWindow(fallback)} " +
                    "(precision ≥ 0.99 without them in every set at W = ∞; W is the smallest within 0.02 of W = ∞ burst recall).",
            )
        }
    }

    private companion object {
        const val THUMBNAIL = 256
        const val THRESHOLDS = 13
        const val MINUTE = 60_000L
        val WINDOWS =
            listOf(1, 2, 5, 10, 30).map { Window(it * MINUTE, "$it min") } + Window(Long.MAX_VALUE, "∞")
    }
}

private operator fun <T> List<T>.component6() = this[5]
