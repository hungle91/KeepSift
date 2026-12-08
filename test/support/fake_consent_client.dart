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
}
