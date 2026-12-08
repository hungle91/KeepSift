import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/scan_repository.dart';
import 'analytics.dart';

/// The scan S02, S03 and S04 share (SYSTEM_DESIGN §4). A run ends only on
/// the scan's own end event, so a cancel or a scan started elsewhere is
/// followed as native reports it.
class ScanViewModel extends ChangeNotifier {
  ScanViewModel(this._repository, [this._analytics]) {
    _events = _repository.events.listen(
      _onEvent,
      onError: (Object _) {
        if (running) _end(ScanFailure.failed);
      },
    );
  }

  final ScanRepository _repository;
  final Analytics? _analytics;
  final _clock = Stopwatch();
  late final StreamSubscription<ScanEvent> _events;
  var _disposed = false;

  /// The last finished scan; null if none has finished or it is not known yet.
  ScanResult? result;

  /// Whether [result] is known; a failed read leaves it unknown rather than
  /// showing figures that may be wrong.
  var resultLoaded = false;

  /// The last read of the stored result threw; [load] tries again.
  var loadFailed = false;

  /// Counts the results a load or a scan gave; [refresh] keeps it, so S04
  /// knows the same scan from a new one.
  var resultScans = 0;

  var running = false;

  // Only the standard scan runs so far (§4).
  static const _mode = 'standard';

  ScanProgress? progress;
  ScanFailure? failure;

  Future<void> load() async {
    final ScanResult? stored;
    try {
      stored = await _repository.lastResult();
    } catch (_) {
      if (!resultLoaded) {
        loadFailed = true;
        _notify();
      }
      return;
    }
    if (resultLoaded) return;
    result = stored;
    resultScans++;
    resultLoaded = true;
    loadFailed = false;
    _notify();
  }

  /// Reads the stored result again after a cleanup shrank it; a failed read
  /// keeps the last one.
  Future<void> refresh() async {
    try {
      result = await _repository.lastResult();
    } catch (_) {
      return;
    }
    _notify();
  }

  Future<void> start() async {
    if (running) return;
    running = true;
    progress = null;
    failure = null;
    _clock
      ..reset()
      ..start();
    _analytics?.scanStarted(_mode);
    _notify();
    try {
      await _repository.start();
    } catch (_) {
      _end(ScanFailure.failed);
    }
  }

  Future<void> cancel() => _repository.cancel();

  /// Whether the user tapped the scan notification (N01) to open S03. The scan
  /// is then running, and its end event is still to come.
  Future<bool> takeOpenRequest() async {
    try {
      if (!await _repository.takeOpenRequest()) return false;
    } catch (_) {
      return false;
    }
    running = true;
    _notify();
    return true;
  }

  void _onEvent(ScanEvent event) {
    switch (event) {
      case ScanProgress():
        running = true;
        progress = event;
        _notify();
      case ScanResult():
        // Without a start here the scan began elsewhere and has no duration.
        if (_clock.isRunning) {
          _analytics?.scanCompleted(_mode, event.scannedCount, _clock.elapsed);
        }
        _clock.stop();
        _analytics?.groupsFound(event.groups.length);
        result = event;
        resultScans++;
        resultLoaded = true;
        loadFailed = false;
        _end(null);
      case ScanCancelled():
        _end(null);
      case ScanFailed(:final reason):
        _end(reason);
    }
  }

  void _end(ScanFailure? reason) {
    _clock.stop();
    running = false;
    progress = null;
    failure = reason;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _events.cancel();
    super.dispose();
  }
}
