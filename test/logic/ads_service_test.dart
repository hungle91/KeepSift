import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/logic/ads_service.dart';

import '../support/fake_analytics.dart';
import '../support/fake_consent_client.dart';

void main() {
  late FakeConsentClient consent;
  late AdsService model;

  setUp(() {
    consent = FakeConsentClient();
    model = AdsService(consent);
  });

  test('ads start only after UMP, once', () async {
    await model.start();
    await model.start();

    expect(consent.calls, ['update', 'form', 'init']);
  });

  test('no ads while UMP does not allow them', () async {
    consent.canRequest = false;
    await model.start();

    expect(consent.calls, ['update', 'form']);
  });

  test('offline: a choice stored earlier still starts ads', () async {
    consent.updateFails = true;
    await model.start();

    expect(consent.calls, ['update', 'init']);
  });

  test('offline with no stored choice: no ads', () async {
    consent
      ..updateFails = true
      ..canRequest = false;
    await model.start();

    expect(consent.calls, ['update']);
  });

  test('reads whether S17 needs the ad choices row', () async {
    consent.optionsRequired = true;
    await model.start();

    expect(model.privacyOptionsRequired, isTrue);
  });

  test('consent given in the privacy options starts ads', () async {
    consent
      ..canRequest = false
      ..optionsRequired = true
      ..choiceInForm = true;
    await model.start();
    await model.openPrivacyOptions();

    expect(consent.calls, ['update', 'form', 'update', 'options', 'init']);
  });

  test('ad choices update consent first, after an offline launch', () async {
    consent
      ..updateFails = true
      ..canRequest = false;
    await model.start();
    consent.updateFails = false;
    await model.openPrivacyOptions();

    expect(consent.calls, ['update', 'update', 'options']);
  });

  test('the S17 row shows even when Mobile Ads fails to start', () async {
    consent
      ..optionsRequired = true
      ..initFails = true;
    await model.start();

    expect(model.privacyOptionsRequired, isTrue);
  });

  test('Pro runs neither UMP nor Mobile Ads', () async {
    var pro = true;
    model = AdsService(consent, isPro: () => pro);
    await model.start();

    expect(consent.calls, isEmpty);

    pro = false;
    await model.start();

    expect(consent.calls, ['update', 'form', 'init']);
  });

  test('a banner impression is logged, a plain load is not', () async {
    final (client, analytics) = fakeAnalytics();
    model = AdsService(consent, analytics: analytics);

    model.loadBanner(onLoaded: () {}, onFailed: () {});
    consent.banners.single.loaded();
    expect(client.events, isEmpty);

    consent.banners.single.impression!();
    expect(client.names, ['ad_impression']);
    expect(client.params('ad_impression'), {'type': 'banner'});
  });

  test('a shown interstitial is logged', () async {
    final (client, analytics) = fakeAnalytics();
    model = AdsService(consent, analytics: analytics);
    await model.start();
    unawaited(model.preloadInterstitial());
    consent.interstitials.single.load();
    await pumpEventQueue();

    final shown = model.showInterstitial();
    consent.interstitials.single.dismissed.complete();
    await shown;

    expect(client.names, ['ad_impression']);
    expect(client.params('ad_impression'), {'type': 'interstitial'});
  });

  group('interstitial', () {
    test('loads only once ads are ready', () async {
      await model.preloadInterstitial();
      expect(consent.interstitials, isEmpty);

      await model.start();
      unawaited(model.preloadInterstitial());

      expect(consent.interstitials, hasLength(1));
    });

    test('Done does not wait for an ad that is still loading', () async {
      await model.start();
      unawaited(model.preloadInterstitial());

      await model.showInterstitial();

      expect(consent.interstitials.single.shown, isFalse);
    });

    test('a failed load shows nothing', () async {
      await model.start();
      final load = model.preloadInterstitial();
      consent.interstitials.single.loaded.completeError(Exception('no fill'));
      await load;

      await model.showInterstitial();

      expect(consent.interstitials.single.shown, isFalse);
    });

    test('at most once per session', () async {
      await model.start();
      final load = model.preloadInterstitial();
      consent.interstitials.single
        ..load()
        ..dismissed.complete();
      await load;

      await model.showInterstitial();
      await model.preloadInterstitial();
      await model.showInterstitial();

      expect(consent.interstitials, hasLength(1));
      expect(consent.interstitials.single.shown, isTrue);
      expect(consent.interstitials.single.disposed, isTrue);
    });

    test('Pro loads and shows none', () async {
      var pro = false;
      model = AdsService(consent, isPro: () => pro);
      await model.start();
      final load = model.preloadInterstitial();
      consent.interstitials.single.load();
      await load;

      pro = true;
      await model.showInterstitial();
      await model.preloadInterstitial();

      expect(consent.interstitials.single.shown, isFalse);
      expect(consent.interstitials, hasLength(1));
    });
  });
}
