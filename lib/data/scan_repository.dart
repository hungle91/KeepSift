import 'package:flutter/services.dart';

import 'core_api.g.dart';

class ScanRepository {
  ScanRepository(this._api);

  final CoreHostApi _api;

  Stream<ScanEvent> get events => scanEvents();

  Future<void> start(ScanMode mode, int maxHamming) async {
    try {
      await _api.startScan(mode, maxHamming);
    } on PlatformException catch (e) {
      // busy: a scan is already running and its events follow, as after a start.
      if (e.code != 'busy') rethrow;
    }
  }

  Future<void> cancel() => _api.cancelScan();

  Future<bool> takeOpenRequest() => _api.takeOpenScanRequest();

  Future<ScanResult?> lastResult() => _api.lastResult();
}
