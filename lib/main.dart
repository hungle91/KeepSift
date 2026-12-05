import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'ui/home_screen.dart';

// Debug only: pseudo-locale for spotting clipped and hardcoded text.
const pseudoLocale = Locale('en', 'XA');
const _forcePseudo = bool.fromEnvironment('PSEUDO_LOCALE');

List<Locale> appLocales({bool pseudo = kDebugMode}) => [
  for (final locale in AppLocalizations.supportedLocales)
    if (pseudo || locale != pseudoLocale) locale,
];

// Android reads Hong Kong and Macau Chinese without a script as Traditional;
// Flutter alone would pick Simplified (SYSTEM_DESIGN §16.1).
Locale _withScript(Locale locale) =>
    locale.languageCode == 'zh' &&
        locale.scriptCode == null &&
        const {'HK', 'MO'}.contains(locale.countryCode)
    ? Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: locale.countryCode,
      )
    : locale;

void main() {
  runApp(const SpaceSenseApp());
}

class SpaceSenseApp extends StatelessWidget {
  const SpaceSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      // Not AppLocalizations.localizationsDelegates: gen_l10n still lists the SDK's
      // Material delegates, which material_ui widgets cannot see.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      locale: kDebugMode && _forcePseudo ? pseudoLocale : null,
      supportedLocales: appLocales(),
      localeListResolutionCallback: (locales, supported) =>
          basicLocaleListResolution(
            locales?.map(_withScript).toList(),
            supported,
          ),
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}
