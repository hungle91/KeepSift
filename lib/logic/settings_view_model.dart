import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/privacy_policy.dart';
import '../data/settings_repository.dart';

/// S17 and the switch on S01 (F74): one value for both screens, and the offline
/// notice for the privacy policy link.
class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel(
    this._settings, {
    Future<bool> Function()? isOnline,
    Future<void> Function(Uri uri)? openUrl,
  }) : analytics = _settings.analyticsEnabled,
       _isOnline = isOnline ?? _hasNetwork,
       _openUrl = openUrl ?? _launch;

  final SettingsRepository _settings;
  final Future<bool> Function() _isOnline;
  final Future<void> Function(Uri uri) _openUrl;

  bool analytics;
  bool policyOffline = false;

  static Future<bool> _hasNetwork() async =>
      !(await Connectivity().checkConnectivity()).contains(
        ConnectivityResult.none,
      );

  static Future<void> _launch(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  /// The switch shows the value that was saved: a failed write puts it back.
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
  }

  Future<void> openPolicy() async {
    final online = await _isOnline();
    if (policyOffline == online) {
      policyOffline = !online;
      notifyListeners();
    }
    if (!online) return;
    try {
      await _openUrl(Uri.parse(privacyPolicyUrl));
    } catch (_) {
      // No app can open the link (no browser): nothing to show or retry.
    }
  }

  /// On resume: a banner left from an earlier try goes once the network is back.
  Future<void> recheck() async {
    if (!policyOffline || !await _isOnline()) return;
    policyOffline = false;
    notifyListeners();
  }
}
