import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

/// One row of S18: [tag] as `locales_config.xml` names it, [name] in the
/// language itself (SYSTEM_DESIGN §16.1), never translated.
class AppLanguage {
  const AppLanguage(this.tag, this.name);

  final String tag;
  final String name;

  Locale get locale => localeFromTag(tag);
}

const appLanguages = [
  AppLanguage('vi', 'Tiếng Việt'),
  AppLanguage('en', 'English'),
  AppLanguage('zh-Hans', '简体中文'),
  AppLanguage('zh-Hant-TW', '繁體中文'),
  AppLanguage('ja', '日本語'),
  AppLanguage('ko', '한국어'),
  AppLanguage('es', 'Español'),
  AppLanguage('fr', 'Français'),
  AppLanguage('de', 'Deutsch'),
  AppLanguage('pt', 'Português'),
  AppLanguage('ru', 'Русский'),
  AppLanguage('ar', 'العربية'),
  AppLanguage('hi', 'हिन्दी'),
  AppLanguage('id', 'Bahasa Indonesia'),
  AppLanguage('th', 'ไทย'),
  AppLanguage('ms', 'Bahasa Melayu'),
  AppLanguage('it', 'Italiano'),
  AppLanguage('tr', 'Türkçe'),
  AppLanguage('pl', 'Polski'),
  AppLanguage('nl', 'Nederlands'),
];

/// Language, script and region of a BCP 47 tag; other subtags are dropped.
Locale localeFromTag(String tag) {
  final parts = tag.split(RegExp('[-_]'));
  String? script;
  String? country;
  for (final part in parts.skip(1)) {
    if (part.length == 4 && script == null && country == null) {
      script = part;
    } else if ((part.length == 2 || part.length == 3) && country == null) {
      country = part.toUpperCase();
    }
  }
  return Locale.fromSubtags(
    languageCode: parts.first.toLowerCase(),
    scriptCode: script,
    countryCode: country,
  );
}

// Android reads Hong Kong and Macau Chinese without a script as Traditional;
// Flutter alone would pick Simplified (SYSTEM_DESIGN §16.1). Only the first
// Chinese entry changes: a later one would otherwise outrank it on script match.
List<Locale>? _traditionalForHkMo(List<Locale>? preferred) {
  final first = preferred?.indexWhere((l) => l.languageCode == 'zh') ?? -1;
  if (first < 0) return preferred;
  final locale = preferred![first];
  if (locale.scriptCode != null ||
      !const {'HK', 'MO'}.contains(locale.countryCode)) {
    return preferred;
  }
  return [...preferred]
    ..[first] = Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
      countryCode: locale.countryCode,
    );
}

/// The app's pick among [supported] for the [preferred] list, the way Android
/// picks among its `values-*` (SYSTEM_DESIGN §16.1).
Locale resolveLocale(List<Locale>? preferred, Iterable<Locale> supported) =>
    basicLocaleListResolution(_traditionalForHkMo(preferred), supported);

/// The row whose translation [tag] shows; English when none fits.
AppLanguage languageOf(String tag) {
  final shown = resolveLocale([localeFromTag(tag)], _translations);
  return appLanguages.firstWhere(
    (l) => resolveLocale([l.locale], _translations) == shown,
    orElse: () => appLanguages.firstWhere((l) => l.tag == 'en'),
  );
}

final _translations = [
  for (final locale in AppLocalizations.supportedLocales)
    if (locale.countryCode != 'XA') locale,
];
