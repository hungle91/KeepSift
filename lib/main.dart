import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/cleanup_repository.dart';
import 'data/core_api.g.dart';
import 'data/history_repository.dart';
import 'data/media_repository.dart';
import 'data/permission_repository.dart';
import 'data/scan_repository.dart';
import 'data/settings_repository.dart';
import 'data/storage_repository.dart';
import 'l10n/app_localizations.dart';
import 'logic/category_view_model.dart';
import 'logic/media_permission_view_model.dart';
import 'logic/results_view_model.dart';
import 'logic/scan_view_model.dart';
import 'logic/settings_view_model.dart';
import 'logic/trash_view_model.dart';
import 'ui/app_shell.dart';
import 'ui/onboarding_screen.dart';
import 'ui/theme.dart';

// Debug only: pseudo-locale for spotting clipped and hardcoded text.
const pseudoLocale = Locale('en', 'XA');
const _forcePseudo = bool.fromEnvironment('PSEUDO_LOCALE');

List<Locale> appLocales({bool pseudo = kDebugMode}) => [
  for (final locale in AppLocalizations.supportedLocales)
    if (pseudo || locale != pseudoLocale) locale,
];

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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = SettingsRepository(await SharedPreferences.getInstance());
  runApp(KeepSiftApp(settings: settings));
}

class KeepSiftApp extends StatelessWidget {
  const KeepSiftApp({
    super.key,
    this.storage,
    this.scan,
    this.media,
    this.permissions,
    this.cleanup,
    this.history,
    this.settings,
  });

  /// Replaced only by tests.
  final StorageRepository? storage;
  final ScanRepository? scan;
  final MediaRepository? media;
  final PermissionRepository? permissions;
  final CleanupRepository? cleanup;
  final HistoryRepository? history;

  /// Null skips onboarding: only tests leave it out.
  final SettingsRepository? settings;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => storage ?? StorageRepository(CoreHostApi())),
        Provider(create: (_) => media ?? MediaRepository(CoreHostApi())),
        Provider(
          create: (_) =>
              permissions ?? PermissionRepository(PermissionHostApi()),
        ),
        Provider(create: (_) => cleanup ?? CleanupRepository(CoreHostApi())),
        Provider(create: (_) => history ?? HistoryRepository(CoreHostApi())),
        if (settings != null) ...[
          Provider.value(value: settings!),
          ChangeNotifierProvider(create: (_) => SettingsViewModel(settings!)),
        ],
        ChangeNotifierProvider(
          create: (context) =>
              MediaPermissionViewModel(context.read<PermissionRepository>())
                ..refresh(),
        ),
        // Lazy: created, and the stored result read, by the first screen that needs it.
        ChangeNotifierProvider(
          create: (_) =>
              ScanViewModel(scan ?? ScanRepository(CoreHostApi()))..load(),
        ),
        // Lazy: read first when the Trash tab opens.
        ChangeNotifierProvider(
          create: (context) => TrashViewModel(
            context.read<CleanupRepository>(),
            context.read<MediaPermissionViewModel>(),
          ),
        ),
        // Lazy: read first when S07 opens.
        Provider(
          create: (context) => CategoryViewModels(
            context.read<MediaRepository>(),
            context.read<MediaPermissionViewModel>(),
            context.read<PermissionRepository>(),
          ),
          dispose: (_, models) => models.dispose(),
        ),
        // Lazy: created by S04 on first open; S05 and S07 share its selection.
        ChangeNotifierProvider(
          create: (context) => ResultsViewModel(
            context.read<ScanViewModel>(),
            context.read<MediaRepository>(),
          ),
        ),
      ],
      child: _app(),
    );
  }

  Widget _app() {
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
          basicLocaleListResolution(_traditionalForHkMo(locales), supported),
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      home: settings?.onboardingSeen ?? true
          ? const AppShell()
          : const OnboardingScreen(),
    );
  }
}
