import 'package:flutter/foundation.dart';

import '../data/consent_client.dart';
import 'analytics.dart';

/// UMP and Mobile Ads start-up (SD §7.1, §8). [start] runs once S02 shows,
/// never on S01, and the Mobile Ads SDK starts only once UMP allows ads.
/// Pro has no ads, so neither UMP nor the SDK runs for it (§8).
class AdsService extends ChangeNotifier {
  AdsService(this._client, {bool Function()? isPro, this.analytics})
    : _isPro = isPro ?? _free;

  final ConsentClient _client;
  final bool Function() _isPro;
  final Analytics? analytics;

  static bool _free() => false;

  bool _started = false;
  bool _initialized = false;

  /// UMP allows ads and the SDK is up: banners may load.
  bool get adsReady => _adsReady;
  bool _adsReady = false;

  /// S17 shows "Ad privacy choices" only when UMP asks for it.
  bool privacyOptionsRequired = false;

  Future<void> start() async {
    if (_started || _isPro()) return;
    _started = true;
    try {
      await _client.update();
      await _client.showFormIfRequired();
    } catch (_) {
      // Offline or no form: a choice stored earlier still decides below.
    }
    await _settle();
  }

  Future<void> openPrivacyOptions() async {
    try {
      // The form fails to load unless consent info was updated in this session,
      // and the update at launch may have failed offline.
      await _client.update();
      await _client.showPrivacyOptions();
    } catch (_) {
      // The form could not open: what UMP stored is read again below.
    }
    await _settle();
  }

  Interstitial? _interstitial;
  bool _loadingInterstitial = false;
  bool _interstitialShown = false;

  /// Starts loading the ad S09 shows after "Done"; never waits for it (§8).
  Future<void> preloadInterstitial() async {
    if (!_adsReady ||
        _isPro() ||
        _interstitialShown ||
        _loadingInterstitial ||
        _interstitial != null) {
      return;
    }
    _loadingInterstitial = true;
    try {
      _interstitial = await _client.loadInterstitial();
    } catch (_) {
      // No ad this time; "Done" goes on without one.
    } finally {
      _loadingInterstitial = false;
    }
  }

  /// At most once per session, and only an ad that is already loaded.
  Future<void> showInterstitial() async {
    final ad = _interstitial;
    if (ad == null || _interstitialShown || _isPro()) return;
    _interstitial = null;
    _interstitialShown = true;
    try {
      await ad.show();
      analytics?.adImpression('interstitial');
    } catch (_) {
      // The ad failed to show; "Done" goes on.
    } finally {
      ad.dispose();
    }
  }

  BannerHandle loadBanner({
    required VoidCallback onLoaded,
    required VoidCallback onFailed,
  }) => _client.loadBanner(
    onLoaded: onLoaded,
    onFailed: onFailed,
    onImpression: () => analytics?.adImpression('banner'),
  );

  Future<void> _settle() async {
    try {
      privacyOptionsRequired = await _client.privacyOptionsRequired();
    } catch (_) {}
    notifyListeners();
    try {
      if (!_initialized && await _client.canRequestAds()) {
        await _client.initializeAds();
        _initialized = true;
        _adsReady = true;
        notifyListeners();
      }
    } catch (_) {
      // The next settle, or the next launch, tries again.
    }
  }
}
