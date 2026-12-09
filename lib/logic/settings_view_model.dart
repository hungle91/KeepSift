import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/privacy_policy.dart';
import '../data/settings_repository.dart';
import '../data/support.dart' as support;
import '../l10n/app_localizations.dart';

/// The S17 rows that need a network; [SettingsViewModel.offline] names the
/// one whose banner shows.
enum OfflineLink { policy, adChoices }

/// S17 and the switch on S01 (F74): one value for both screens, the offline
/// notice for the privacy policy and ad choices, and the translation report (F72).
class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel(
    this._settings, {
    Future<bool> Function()? isOnline,
    Future<void> Function(Uri uri)? openUrl,
    Future<String> Function()? appVersion,
    Future<void> Function()? showAdChoices,
    Future<void> Function(bool enabled)? applyConsent,
  }) : analytics = _settings.analyticsEnabled,
       similarThreshold = _settings.similarThreshold,
       _showAdChoices = showAdChoices ?? _none,
       _applyConsent = applyConsent ?? ((_) async {}),
       _isOnline = isOnline ?? _hasNetwork,
       _openUrl = openUrl ?? _launch,
       _appVersion = appVersion ?? support.appVersion;

  final SettingsRepository _settings;
  final Future<bool> Function() _isOnline;
  final Future<void> Function(Uri uri) _openUrl;
  final Future<String> Function() _appVersion;
  final Future<void> Function() _showAdChoices;
  final Future<void> Function(bool enabled) _applyConsent;

  bool analytics;
  int similarThreshold;
  OfflineLink? offline;

  static Future<bool> _hasNetwork() async =>
      !(await Connectivity().checkConnectivity()).contains(
        ConnectivityResult.none,
      );

  static Future<void> _none() async {}

  static Future<void> _launch(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  /// The switch shows the value that was saved: a failed write puts it back.
  /// Collection follows the saved value at once.
  Future<void> setAnalytics(bool value) async {
    final saved = analytics;
    analytics = value;
    notifyListeners();
    var written = false;
    try {
      written = await _settings.setAnalyticsEnabled(value);
    } catch (_) {}
    if (!written) {
      analytics = saved;
      notifyListeners();
    }
    try {
      await _applyConsent(analytics);
    } catch (_) {}
  }

  /// Pro sensitivity (F27): the value of the next scan. Like [setAnalytics], a
  /// failed write puts the saved value back.
  Future<void> setSimilarThreshold(int value) async {
    final saved = similarThreshold;
    similarThreshold = value;
    notifyListeners();
    var written = false;
    try {
      written = await _settings.setSimilarThreshold(value);
    } catch (_) {}
    if (!written) {
      similarThreshold = saved;
      notifyListeners();
    }
  }

  /// [localeName] is [AppLocalizations.localeName], so the page matches the app.
  Future<void> openPolicy(String localeName) => _whenOnline(
    OfflineLink.policy,
    () => _openUrl(privacyPolicyUri(localeName)),
  );

  /// The UMP privacy options form needs the network to load.
  Future<void> openAdChoices() =>
      _whenOnline(OfflineLink.adChoices, _showAdChoices);

  /// "Try again" on the banner: opens again what [offline] names.
  Future<void> retryOffline(String localeName) => switch (offline) {
    OfflineLink.policy => openPolicy(localeName),
    OfflineLink.adChoices => openAdChoices(),
    null => Future.value(),
  };

  Future<void> _whenOnline(
    OfflineLink link,
    Future<void> Function() open,
  ) async {
    final online = await _isOnline();
    final next = online ? null : link;
    if (offline != next) {
      offline = next;
      notifyListeners();
    }
    if (!online) return;
    try {
      await open();
    } catch (_) {
      // No app can open the link (no browser): nothing to show or retry.
    }
  }

  /// On resume: a banner left from an earlier try goes once the network is back.
  Future<void> recheck() async {
    if (offline == null || !await _isOnline()) return;
    offline = null;
    notifyListeners();
  }

  /// An email with the translation shown ([AppLocalizations.localeName]) and
  /// the app version. Which string is wrong is left to the user (SCREENS S17).
  Future<void> reportTranslation(AppLocalizations l10n) async {
    String version;
    try {
      version = await _appVersion();
    } catch (_) {
      version = '?';
    }
    // Not Uri.queryParameters: it encodes spaces as +, which mail apps keep.
    final query = {
      'subject': l10n.translationReportSubject,
      'body': l10n.translationReportBody(l10n.localeName, version),
    }.entries.map((e) => '${e.key}=${Uri.encodeComponent(e.value)}').join('&');
    try {
      await _openUrl(
        Uri(scheme: 'mailto', path: support.supportEmail, query: query),
      );
    } catch (_) {
      // No email app: nothing to show or retry, as with the policy link.
    }
  }
}
