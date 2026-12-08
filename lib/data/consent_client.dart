import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

// Debug only (SD §8): UMP_EEA=true makes this device look like it is in the EEA;
// a real phone also needs its hash from logcat in UMP_TEST_DEVICE, emulators do not.
const _debugEea = bool.fromEnvironment('UMP_EEA');
const _debugDevice = String.fromEnvironment('UMP_TEST_DEVICE');

// Google's test banner unit in debug; `banner_results` (docs/PLAY_CONSOLE_SETUP.md) in release.
const _bannerUnitId = kDebugMode
    ? 'ca-app-pub-3940256099942544/6300978111'
    : 'ca-app-pub-6788084596628041/7500273848';

const _interstitialUnitId = kDebugMode
    ? 'ca-app-pub-3940256099942544/1033173712'
    : 'ca-app-pub-6788084596628041/8166167458';

/// A loaded interstitial.
abstract class Interstitial {
  /// Completes when the ad is dismissed or could not show.
  Future<void> show();

  void dispose();
}

class _PlayInterstitial implements Interstitial {
  _PlayInterstitial(this._ad);

  final InterstitialAd _ad;

  @override
  Future<void> show() {
    final done = Completer<void>();
    _ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (_) => done.complete(),
      onAdFailedToShowFullScreenContent: (_, _) => done.complete(),
    );
    unawaited(_ad.show());
    return done.future;
  }

  @override
  void dispose() => _ad.dispose();
}

/// A banner being loaded; [widget] shows it, [dispose] frees it.
class BannerHandle {
  const BannerHandle(this.widget, this.dispose);

  final Widget widget;
  final VoidCallback dispose;
}

/// The UMP and Mobile Ads calls [AdsService] makes; tests replace it.
class ConsentClient {
  const ConsentClient();

  /// Completes with an error when UMP cannot reach its server, or after
  /// [_updateLimit]: the plugin calls neither listener on some errors.
  Future<void> update() {
    final done = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(
        consentDebugSettings: kDebugMode && _debugEea
            ? ConsentDebugSettings(
                debugGeography: DebugGeography.debugGeographyEea,
                testIdentifiers: [if (_debugDevice.isNotEmpty) _debugDevice],
              )
            : null,
      ),
      done.complete,
      done.completeError,
    );
    return done.future.timeout(_updateLimit);
  }

  static const _updateLimit = Duration(seconds: 15);

  Future<void> showFormIfRequired() =>
      ConsentForm.loadAndShowConsentFormIfRequired((_) {});

  Future<bool> canRequestAds() => ConsentInformation.instance.canRequestAds();

  Future<bool> privacyOptionsRequired() async =>
      await ConsentInformation.instance.getPrivacyOptionsRequirementStatus() ==
      PrivacyOptionsRequirementStatus.required;

  Future<void> showPrivacyOptions() =>
      ConsentForm.showPrivacyOptionsForm((_) {});

  Future<void> initializeAds() => MobileAds.instance.initialize();

  /// Completes with an error when the ad cannot load.
  Future<Interstitial> loadInterstitial() {
    final loaded = Completer<Interstitial>();
    InterstitialAd.load(
      adUnitId: _interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => loaded.complete(_PlayInterstitial(ad)),
        onAdFailedToLoad: loaded.completeError,
      ),
    );
    return loaded.future;
  }

  /// 320x50, the size S04 reserves room for (SCREENS S04). The caller
  /// disposes the handle, also after [onFailed].
  BannerHandle loadBanner({
    required VoidCallback onLoaded,
    required VoidCallback onFailed,
    VoidCallback? onImpression,
  }) {
    final ad = BannerAd(
      adUnitId: _bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => onLoaded(),
        onAdFailedToLoad: (_, _) => onFailed(),
        onAdImpression: (_) => onImpression?.call(),
      ),
    )..load();
    return BannerHandle(AdWidget(ad: ad), ad.dispose);
  }
}
