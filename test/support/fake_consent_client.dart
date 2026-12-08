import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:keepsift/data/consent_client.dart';

/// UMP and Mobile Ads without the plugin; [calls] records the order.
class FakeConsentClient implements ConsentClient {
  final calls = <String>[];
  bool updateFails = false;
  bool canRequest = true;
  bool optionsRequired = false;
  bool initFails = false;

  /// What the privacy options form sets [canRequest] to when it closes.
  bool? choiceInForm;

  @override
  Future<void> update() async {
    calls.add('update');
    if (updateFails) throw Exception('offline');
  }

  @override
  Future<void> showFormIfRequired() async => calls.add('form');

  @override
  Future<bool> canRequestAds() async => canRequest;

  @override
  Future<bool> privacyOptionsRequired() async => optionsRequired;

  @override
  Future<void> showPrivacyOptions() async {
    calls.add('options');
    canRequest = choiceInForm ?? canRequest;
  }

  @override
  Future<void> initializeAds() async {
    if (initFails) throw Exception('init');
    calls.add('init');
  }

  /// Interstitial loads asked for; a test completes each one.
  final interstitials = <FakeInterstitial>[];

  @override
  Future<Interstitial> loadInterstitial() {
    final ad = FakeInterstitial();
    interstitials.add(ad);
    return ad.loaded.future;
  }

  /// Banners asked for; a test calls [BannerRequest.loaded] or [BannerRequest.failed].
  final banners = <BannerRequest>[];

  @override
  BannerHandle loadBanner({
    required VoidCallback onLoaded,
    required VoidCallback onFailed,
    VoidCallback? onImpression,
  }) {
    final request = BannerRequest(onLoaded, onFailed, onImpression);
    banners.add(request);
    return BannerHandle(
      const SizedBox(key: Key('banner'), width: 320, height: 50),
      () => request.disposed = true,
    );
  }
}

class BannerRequest {
  BannerRequest(this.loaded, this.failed, this.impression);

  final VoidCallback loaded;
  final VoidCallback failed;
  final VoidCallback? impression;
  bool disposed = false;
}

class FakeInterstitial implements Interstitial {
  final loaded = Completer<Interstitial>();
  final dismissed = Completer<void>();
  bool shown = false;
  bool disposed = false;

  void load() => loaded.complete(this);

  @override
  Future<void> show() {
    shown = true;
    return dismissed.future;
  }

  @override
  void dispose() => disposed = true;
}
