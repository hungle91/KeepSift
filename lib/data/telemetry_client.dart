import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Turns Firebase collection on or off (§13); the manifest keeps it off until
/// this runs with true. Debug builds never send.
class TelemetryClient {
  const TelemetryClient();

  Future<void> setEnabled(bool enabled) async {
    final on = enabled && !kDebugMode;
    await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(on);
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(on);
  }
}
