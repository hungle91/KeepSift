import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

// Debug only (SD §8): UMP_EEA=true makes this device look like it is in the EEA;
// a real phone also needs its hash from logcat in UMP_TEST_DEVICE, emulators do not.
const _debugEea = bool.fromEnvironment('UMP_EEA');
const _debugDevice = String.fromEnvironment('UMP_TEST_DEVICE');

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
}
