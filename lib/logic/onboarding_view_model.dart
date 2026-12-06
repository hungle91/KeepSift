import 'package:flutter/foundation.dart';

import '../data/permission_repository.dart';
import '../data/settings_repository.dart';

/// S01. Either button ends onboarding; a refused or failed permission request
/// leads to S02 without access like "Later" does.
class OnboardingViewModel extends ChangeNotifier {
  OnboardingViewModel(this._settings, this._permissions)
    : analytics = _settings.analyticsEnabled;

  final SettingsRepository _settings;
  final PermissionRepository _permissions;

  bool analytics;
  bool busy = false;

  Future<void> setAnalytics(bool value) async {
    analytics = value;
    notifyListeners();
    await _settings.setAnalyticsEnabled(value);
  }

  Future<void> finish({required bool requestAccess}) async {
    if (busy) return;
    busy = true;
    notifyListeners();
    if (requestAccess) {
      try {
        await _permissions.requestMedia();
      } catch (_) {
        // Same as a refusal: S02 shows the state without access.
      }
    }
    try {
      await _settings.markOnboardingSeen();
    } catch (_) {
      // S01 shows again next launch; leaving now beats trapping the user here.
    }
  }
}
