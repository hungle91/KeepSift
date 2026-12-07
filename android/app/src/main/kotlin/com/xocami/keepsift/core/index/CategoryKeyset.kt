package com.xocami.keepsift.core.index

/** The rows after ([afterSize], [afterId]) in `_size DESC, _id ASC` order; null for the first page. */
internal fun keysetSelection(afterSize: Long?, afterId: Long?): Pair<String, Array<String>>? {
    require((afterSize == null) == (afterId == null)) { "afterSize and afterId go together" }
    if (afterSize == null || afterId == null) return null
    return "(_size < ?) OR (_size = ? AND _id > ?)" to arrayOf("$afterSize", "$afterSize", "$afterId")
}
