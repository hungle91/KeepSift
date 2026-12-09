import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/analytics_client.dart';
import 'data/cleanup_repository.dart';
import 'data/consent_client.dart';
import 'data/core_api.g.dart';
import 'data/entitlement_repository.dart';
import 'data/compress_repository.dart';
import 'data/history_repository.dart';
import 'data/locale_repository.dart';
import 'data/media_repository.dart';
import 'data/permission_repository.dart';
import 'data/scan_repository.dart';
import 'data/settings_repository.dart';
import 'data/telemetry_client.dart';
import 'data/storage_repository.dart';
import 'l10n/app_localizations.dart';
import 'logic/ads_service.dart';
import 'logic/analytics.dart';
import 'logic/app_languages.dart';
import 'logic/category_view_model.dart';
import 'logic/compress_run_view_model.dart';
import 'logic/entitlement_view_model.dart';
import 'logic/locale_view_model.dart';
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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final prefs = await SharedPreferences.getInstance();
  final settings = SettingsRepository(prefs);
  await const TelemetryClient()
      .setEnabled(settings.analyticsEnabled)
      .catchError((_) {});
  final billing = InAppPurchase.instance;
  final entitlement = EntitlementRepository(
    billing,
    billing.getPlatformAddition<InAppPurchaseAndroidPlatformAddition>(),
    prefs,
  );
  final locales = LocaleRepository(CoreHostApi());
  // Read before the first frame, so it never shows in the wrong language.
  final tag = await locales.appLocale().catchError((_) => null);
  runApp(
    KeepSiftApp(
      settings: settings,
      entitlement: entitlement,
      locales: locales,
      appLocale: tag,
    ),
  );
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
    this.compress,
    this.settings,
    this.entitlement,
    this.locales,
    this.appLocale,
    this.consent,
    this.analytics,
  });

  /// Replaced only by tests.
  final StorageRepository? storage;
  final ScanRepository? scan;
  final MediaRepository? media;
  final PermissionRepository? permissions;
  final CleanupRepository? cleanup;
  final HistoryRepository? history;
  final CompressRepository? compress;

  /// Null skips onboarding: only tests leave it out.
  final SettingsRepository? settings;

  /// Null leaves Pro out: only tests leave it out.
  final EntitlementRepository? entitlement;

  final LocaleRepository? locales;

  /// The language Android kept, read before the app starts.
  final String? appLocale;

  /// Replaced only by tests; ads and UMP run only with [settings].
  final ConsentClient? consent;

  /// Replaced only by tests; events are sent only with [settings].
  final AnalyticsClient? analytics;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        if (settings != null)
          Provider(
            create: (_) => Analytics(analytics ?? const AnalyticsClient()),
          ),
        ChangeNotifierProvider(
          create: (_) => LocaleViewModel(
            locales ?? LocaleRepository(CoreHostApi()),
            appLocale,
          ),
        ),
        Provider(create: (_) => storage ?? StorageRepository(CoreHostApi())),
        Provider(create: (_) => media ?? MediaRepository(CoreHostApi())),
        Provider(
          create: (_) =>
              permissions ?? PermissionRepository(PermissionHostApi()),
        ),
        Provider(create: (_) => cleanup ?? CleanupRepository(CoreHostApi())),
        Provider(create: (_) => compress ?? CompressRepository(CoreHostApi())),
        Provider(create: (_) => history ?? HistoryRepository(CoreHostApi())),
        if (entitlement != null)
          // Eager: a purchase finishing while the app is open must unlock and
          // be acknowledged even before any screen asks about Pro.
          ChangeNotifierProvider(
            lazy: false,
            create: (context) =>
                EntitlementViewModel(entitlement!, context.read<Analytics?>())
                  ..refresh(),
          ),
        if (settings != null) ...[
          Provider.value(value: settings!),
          ChangeNotifierProvider(
            create: (context) => AdsService(
              consent ?? const ConsentClient(),
              isPro: () =>
                  context.read<EntitlementViewModel?>()?.isPro ?? false,
              analytics: context.read<Analytics>(),
            ),
          ),
          ChangeNotifierProvider(
            create: (context) => SettingsViewModel(
              settings!,
              showAdChoices: context.read<AdsService>().openPrivacyOptions,
              applyConsent: const TelemetryClient().setEnabled,
            ),
          ),
        ],
        ChangeNotifierProvider(
          create: (context) =>
              MediaPermissionViewModel(context.read<PermissionRepository>())
                ..refresh(),
        ),
        // Lazy: created, and the stored result read, by the first screen that needs it.
        ChangeNotifierProvider(
          create: (context) => ScanViewModel(
            scan ?? ScanRepository(CoreHostApi()),
            context.read<Analytics?>(),
            // Free keeps the calibrated T whatever was saved.
            () => context.read<EntitlementViewModel?>()?.isPro ?? false
                ? settings?.similarThreshold
                : null,
          )..load(),
        ),
        // Created by AppShell's first frame, so it hears a compression that
        // ended while the app was away (SCREENS S13).
        ChangeNotifierProvider(
          create: (context) => CompressRunViewModel(
            context.read<CompressRepository>(),
            context.read<Analytics?>(),
          ),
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
      child: Consumer<LocaleViewModel>(
        builder: (_, model, _) => _app(model.locale),
      ),
    );
  }

  Widget _app(Locale? locale) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      // Not AppLocalizations.localizationsDelegates: gen_l10n still lists the SDK's
      // Material delegates, which material_ui widgets cannot see.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      builder: (context, child) {
        context.read<Analytics?>()?.language(
          Localizations.localeOf(context).languageCode,
        );
        return child!;
      },
      locale: kDebugMode && _forcePseudo ? pseudoLocale : locale,
      supportedLocales: appLocales(),
      localeListResolutionCallback: (locales, supported) =>
          resolveLocale(locales, supported),
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      home: settings?.onboardingSeen ?? true
          ? const AppShell()
          : const OnboardingScreen(),
    );
  }
}
