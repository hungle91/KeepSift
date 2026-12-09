import 'package:shared_preferences/shared_preferences.dart';

/// Simple settings (SYSTEM_DESIGN §6). Reads are synchronous: the caller loads
/// the preferences once before `runApp`.
class SettingsRepository {
  SettingsRepository(this._prefs);

  static const _onboardingSeen = 'onboarding_seen';
  static const _analytics = 'analytics_enabled';
  static const _similarThreshold = 'similar_threshold';

  /// T of SYSTEM_DESIGN §5.3: the calibrated value, which is also the loosest
  /// one that stays precise; Pro can only go stricter, down to [minSimilarThreshold].
  static const defaultSimilarThreshold = 6;
  static const minSimilarThreshold = 4;

  final SharedPreferences _prefs;

  bool get onboardingSeen => _prefs.getBool(_onboardingSeen) ?? false;

  /// Off until the user turns it on (FEATURE_MATRIX Q8).
  bool get analyticsEnabled => _prefs.getBool(_analytics) ?? false;

  /// What the Pro sensitivity slider saved, never outside the allowed range.
  int get similarThreshold =>
      (_prefs.getInt(_similarThreshold) ?? defaultSimilarThreshold).clamp(
        minSimilarThreshold,
        defaultSimilarThreshold,
      );

  Future<void> markOnboardingSeen() => _prefs.setBool(_onboardingSeen, true);

  /// False when the platform could not write the value.
  Future<bool> setAnalyticsEnabled(bool value) =>
      _prefs.setBool(_analytics, value);

  Future<bool> setSimilarThreshold(int value) =>
      _prefs.setInt(_similarThreshold, value);
}
