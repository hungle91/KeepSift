package com.xocami.keepsift.core.locale

import android.app.LocaleManager
import android.content.Context
import android.content.res.Configuration
import android.os.Build
import android.os.LocaleList

/**
 * The language picked for the app (§16.2). Android 13+ keeps it in [LocaleManager], which the
 * system Settings share; before 13 the app keeps it and applies it itself.
 */
object AppLocale {
    private const val PREFS = "app_locale"
    private const val KEY = "tag"

    private val hasLocaleManager get() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU

    /** A BCP 47 tag, or null to follow the system. */
    fun get(context: Context): String? {
        if (!hasLocaleManager) return storedTag(context)
        moveToSystem(context)
        val locales = manager(context).applicationLocales
        return if (locales.isEmpty) null else locales[0].toLanguageTag()
    }

    fun set(context: Context, tag: String?) {
        if (hasLocaleManager) {
            manager(context).applicationLocales =
                if (tag == null) LocaleList.getEmptyLocaleList() else LocaleList.forLanguageTags(tag)
        } else {
            val edit = prefs(context).edit()
            (if (tag == null) edit.remove(KEY) else edit.putString(KEY, tag)).apply()
        }
    }

    /** [context] in the app's language, for text drawn without Flutter (§16.3). */
    fun localized(context: Context): Context {
        if (hasLocaleManager) return context
        val tag = storedTag(context) ?: return context
        val config = Configuration(context.resources.configuration).apply { setLocales(LocaleList.forLanguageTags(tag)) }
        return context.createConfigurationContext(config)
    }

    // A pick made before the device moved up to Android 13.
    private fun moveToSystem(context: Context) {
        val tag = storedTag(context) ?: return
        val manager = manager(context)
        if (manager.applicationLocales.isEmpty) manager.applicationLocales = LocaleList.forLanguageTags(tag)
        prefs(context).edit().remove(KEY).apply()
    }

    private fun manager(context: Context) = context.getSystemService(LocaleManager::class.java)

    private fun storedTag(context: Context) = prefs(context).getString(KEY, null)

    private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
}
