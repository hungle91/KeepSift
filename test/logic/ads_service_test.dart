import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/logic/ads_service.dart';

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
}
