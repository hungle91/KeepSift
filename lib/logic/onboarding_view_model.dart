import 'package:flutter/foundation.dart';

import '../data/settings_repository.dart';
import 'media_permission_view_model.dart';

/// S01. Either button ends onboarding; a refused or failed permission request
/// leads to S02 without access like "Later" does.
class OnboardingViewModel extends ChangeNotifier {
  OnboardingViewModel(this._settings, this._access)
    : analytics = _settings.analyticsEnabled;

  final SettingsRepository _settings;
  final MediaPermissionViewModel _access;

  bool analytics;
  bool busy = false;

  Future<void> setAnalytics(bool value) async {
    analytics = value;
    notifyListeners();
    // The shown value must be the saved one (F74): back to it when the write fails.
    var saved = false;
    try {
      saved = await _settings.setAnalyticsEnabled(value);
    } catch (_) {}
    if (!saved) {
      analytics = _settings.analyticsEnabled;
      notifyListeners();
    }
  }

  Future<void> finish({required bool requestAccess}) async {
    if (busy) return;
    busy = true;
    notifyListeners();
    // A failed request is a refusal: S02 shows the state without access.
    if (requestAccess) await _access.grant();
    try {
      await _settings.markOnboardingSeen();
    } catch (_) {
      // S01 shows again next launch; leaving now beats trapping the user here.
    }
  }
}
