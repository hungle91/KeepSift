package com.xocami.keepsift.core.index

private val TRASH_PREFIX = Regex("""^\.trashed-\d+-""")

/** [name] without the `.trashed-<expiry>-` prefix MediaStore may give a trashed file `[HYP]`; null if nothing is left. */
internal fun trashName(name: String?): String? = name?.replaceFirst(TRASH_PREFIX, "")?.ifEmpty { null }
