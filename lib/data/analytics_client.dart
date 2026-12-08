import 'package:firebase_analytics/firebase_analytics.dart';

/// Firebase Analytics calls; tests replace it. Collection itself is switched
/// by [TelemetryClient], so with consent off these send nothing.
class AnalyticsClient {
  const AnalyticsClient();

  Future<void> log(String name, Map<String, String> params) async {
    try {
      await FirebaseAnalytics.instance.logEvent(name: name, parameters: params);
    } catch (_) {}
  }

  Future<void> setLanguage(String tag) async {
    try {
      await FirebaseAnalytics.instance.setUserProperty(
        name: 'app_language',
        value: tag,
      );
    } catch (_) {}
  }
}
