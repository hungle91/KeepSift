package com.xocami.keepsift.core.index

/** Basic rule only; per-manufacturer folder and file names come with RuleWorker (§5.6). */
fun isScreenshot(relativePath: String?, displayName: String?): Boolean =
    listOfNotNull(relativePath, displayName).any { it.contains("screenshot", ignoreCase = true) }
