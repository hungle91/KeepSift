import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/entitlement_repository.dart';
import '../data/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/ads_service.dart';
import '../logic/analytics.dart';
import '../logic/entitlement_view_model.dart';
import '../logic/locale_view_model.dart';
import '../logic/settings_view_model.dart';
import 'history_screen.dart';
import 'language_screen.dart';
import 'pro_screen.dart';
import 'status_banner.dart';
import 'theme.dart';

/// S17 (SCREENS S17): only the rows that have shipped.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<SettingsViewModel?>()?.recheck();
    }
  }

  Future<void> _restore(EntitlementViewModel entitlement) async {
    final result = await entitlement.restorePurchase();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final text = switch (result) {
      RestoreResult.restored => l10n.proRestoredSnack,
      RestoreResult.notFound => l10n.proNotFound,
      RestoreResult.failed => l10n.proRestoreFailed,
    };
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Null only when a test builds the app without settings.
    final model = context.watch<SettingsViewModel?>();
    final language = context.watch<LocaleViewModel>().language;
    final ads = context.watch<AdsService?>();
    final entitlement = context.watch<EntitlementViewModel?>();
    final pro = entitlement?.isPro ?? false;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: model == null
          ? const SizedBox.shrink()
          : ListView(
              children: [
                if (model.offline case final link?)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      Space.s8,
                      Space.s16,
                      Space.s8,
                    ),
                    child: StatusBanner(
                      message: switch (link) {
                        OfflineLink.policy => l10n.settingsPolicyOffline,
                        OfflineLink.adChoices => l10n.settingsAdChoicesOffline,
                      },
                      actionLabel: l10n.retryButton,
                      onAction: () => model.retryOffline(l10n.localeName),
                    ),
                  ),
                if (entitlement != null) ...[
                  if (pro)
                    ListTile(
                      minTileHeight: 64,
                      title: Text(l10n.proTitle),
                      subtitle: Text(l10n.settingsProOwned),
                    )
                  else ...[
                    _Row(
                      title: l10n.proTitle,
                      subtitle: Text(
                        entitlement.status == ProStatus.pending
                            ? l10n.settingsProPending
                            : l10n.settingsProSubtitle,
                      ),
                      onTap: () {
                        context.read<Analytics?>()?.paywallView('settings');
                        Navigator.of(context).push(ProScreen.page());
                      },
                    ),
                    ListTile(
                      minTileHeight: 64,
                      title: Text(l10n.proRestoreButton),
                      onTap: () => _restore(entitlement),
                    ),
                  ],
                ],
                _Row(
                  title: l10n.languageTitle,
                  subtitle: language == null
                      ? Text(l10n.languageSystem)
                      : LanguageName(language),
                  onTap: () =>
                      Navigator.of(context).push(LanguageScreen.page()),
                ),
                if (entitlement != null)
                  if (pro)
                    _SensitivityRow(
                      value: model.similarThreshold,
                      onChanged: model.setSimilarThreshold,
                    )
                  else
                    _Row(
                      title: l10n.settingsSensitivityTitle,
                      subtitle: Text(l10n.settingsSensitivityPro),
                      onTap: () {
                        context.read<Analytics?>()?.paywallView('sensitivity');
                        Navigator.of(context).push(ProScreen.page());
                      },
                    ),
                _Row(
                  title: l10n.historyTitle,
                  onTap: () => Navigator.of(context).push(HistoryScreen.page()),
                ),
                SwitchListTile(
                  title: Text(l10n.onboardingAnalyticsTitle),
                  subtitle: Text(l10n.onboardingAnalyticsBody),
                  value: model.analytics,
                  onChanged: model.setAnalytics,
                ),
                if (!pro && (ads?.privacyOptionsRequired ?? false))
                  _Row(
                    title: l10n.settingsAdChoices,
                    onTap: model.openAdChoices,
                  ),
                _Row(
                  title: l10n.onboardingPolicyLink,
                  onTap: () => model.openPolicy(l10n.localeName),
                ),
                _Row(
                  title: l10n.translationReportTitle,
                  onTap: () => model.reportTranslation(l10n),
                ),
              ],
            ),
    );
  }
}

/// F27: three steps of T, the calibrated one last. The slider sets the value of
/// the next scan, so it saves on release rather than on every step.
class _SensitivityRow extends StatefulWidget {
  const _SensitivityRow({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  State<_SensitivityRow> createState() => _SensitivityRowState();
}

class _SensitivityRowState extends State<_SensitivityRow> {
  int? _dragging;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final value = _dragging ?? widget.value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          minTileHeight: 64,
          title: Text(l10n.settingsSensitivityTitle),
          subtitle: Text(l10n.settingsSensitivityBody),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.s8),
          child: Semantics(
            label: l10n.settingsSensitivityLabel,
            child: Slider(
              min: SettingsRepository.minSimilarThreshold.toDouble(),
              max: SettingsRepository.defaultSimilarThreshold.toDouble(),
              divisions:
                  SettingsRepository.defaultSimilarThreshold -
                  SettingsRepository.minSimilarThreshold,
              value: value.toDouble(),
              onChanged: (v) => setState(() => _dragging = v.round()),
              onChangeEnd: (v) {
                setState(() => _dragging = null);
                widget.onChanged(v.round());
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.title, this.subtitle, required this.onTap});

  final String title;
  final Widget? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    minTileHeight: 64,
    title: Text(title),
    subtitle: subtitle,
    trailing: const Icon(Icons.chevron_right),
    onTap: onTap,
  );
}
