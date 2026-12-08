import 'package:shared_preferences/shared_preferences.dart';

/// Simple settings (SYSTEM_DESIGN §6). Reads are synchronous: the caller loads
/// the preferences once before `runApp`.
class SettingsRepository {
  SettingsRepository(this._prefs);

  static const _onboardingSeen = 'onboarding_seen';
  static const _analytics = 'analytics_enabled';

  final SharedPreferences _prefs;

  bool get onboardingSeen => _prefs.getBool(_onboardingSeen) ?? false;

  /// Off until the user turns it on (FEATURE_MATRIX Q8).
  bool get analyticsEnabled => _prefs.getBool(_analytics) ?? false;

  Future<void> markOnboardingSeen() => _prefs.setBool(_onboardingSeen, true);

  /// False when the platform could not write the value.
  Future<bool> setAnalyticsEnabled(bool value) =>
      _prefs.setBool(_analytics, value);
}
