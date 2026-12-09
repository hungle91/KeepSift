import '../data/analytics_client.dart';

/// The events of SYSTEM_DESIGN §13 and the language property of §16.9.
/// Counts and sizes leave as buckets only; no event carries a file name, a
/// path, a hash or a location.
class Analytics {
  Analytics(this._client);

  final AnalyticsClient _client;
  String? _language;

  static String countBucket(int n) => switch (n) {
    <= 0 => '0',
    < 10 => '1-9',
    < 50 => '10-49',
    < 200 => '50-199',
    < 1000 => '200-999',
    _ => '1000+',
  };

  static String bytesBucket(int bytes) => switch (bytes) {
    < 10 << 20 => '<10MB',
    < 100 << 20 => '10-100MB',
    < 1 << 30 => '100MB-1GB',
    < 10 << 30 => '1-10GB',
    _ => '10GB+',
  };

  static String durationBucket(Duration d) => switch (d.inSeconds) {
    < 10 => '<10s',
    < 30 => '10-30s',
    < 60 => '30-60s',
    < 180 => '1-3m',
    < 600 => '3-10m',
    _ => '10m+',
  };

  /// The share of [before] a compression saved, in steps of 10%.
  static String savedRatioBucket(int before, int after) {
    final step = before <= 0
        ? 0
        : ((before - after) * 10 ~/ before).clamp(0, 9);
    return '${step * 10}-${step * 10 + 10}%';
  }

  void scanStarted(String mode) => _log('scan_started', {'mode': mode});

  void scanCompleted(String mode, int count, Duration duration) =>
      _log('scan_completed', {
        'mode': mode,
        'count_bucket': countBucket(count),
        'duration_bucket': durationBucket(duration),
      });

  void groupsFound(int groups) =>
      _log('groups_found', {'n_bucket': countBucket(groups)});

  void selectionWhatIf(int bytes) =>
      _log('selection_whatif', {'bytes_bucket': bytesBucket(bytes)});

  void deleteConfirmed(String action, int count) => _log('delete_confirmed', {
    'action': action,
    'count_bucket': countBucket(count),
  });

  void trashRestore() => _log('trash_restore', {});

  void paywallView(String source) => _log('paywall_view', {'source': source});

  void purchaseSuccess() => _log('purchase_success', {});

  void adImpression(String type) => _log('ad_impression', {'type': type});

  /// [before] and [after]: the originals and copies of the [count] pairs made.
  void compressCompleted(String level, int count, int before, int after) =>
      _log('compress_completed', {
        'level': level,
        'count_bucket': countBucket(count),
        'saved_ratio_bucket': savedRatioBucket(before, after),
      });

  /// Sets the property only when the language changed since the last call.
  void language(String tag) {
    if (tag == _language) return;
    _language = tag;
    _client.setLanguage(tag);
  }

  void _log(String name, Map<String, String> params) =>
      _client.log(name, params);
}
