import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/compress_repository.dart';
import '../data/core_api.g.dart';
import 'analytics.dart';

enum StartResult { started, busy, failed }

/// The compression S12, S13 and S02 share (SYSTEM_DESIGN §5.5, SCREENS S13),
/// for the life of the app. It keeps the end of the last run until the user
/// keeps the originals, moves them to the trash or starts another run.
class CompressRunViewModel extends ChangeNotifier {
  CompressRunViewModel(this._repository, [this._analytics]) {
    _events = _repository.events.listen(
      _onEvent,
      onError: (Object _) {
        if (running) _end(_failed);
      },
    );
  }

  static final _failed = CompressFinished(
    pairs: [],
    noGain: 0,
    unreadable: 0,
    stop: CompressStop.failed,
  );

  final CompressRepository _repository;
  final Analytics? _analytics;
  late final StreamSubscription<CompressEvent> _events;
  var _disposed = false;

  /// What the last run started here compressed, for "Try again".
  var _ids = const <int>[];
  CompressLevel? _level;

  /// A run started here has not ended, so its level is known.
  var _startedHere = false;

  var running = false;

  /// "Cancel" was pressed and the run has not ended yet.
  var cancelling = false;

  /// Null before the first report of the running compression.
  CompressProgress? progress;

  /// The end of the last run while it waits for the user's choice; never a
  /// cancel that made no copy.
  CompressFinished? result;

  int get originalBytes =>
      (result?.pairs ?? const []).fold(0, (sum, p) => sum + p.originalSize);

  int get copyBytes =>
      (result?.pairs ?? const []).fold(0, (sum, p) => sum + p.copySize);

  Future<StartResult> start(List<int> ids, CompressLevel level) async {
    final wasRunning = running;
    final last = result;
    _ids = ids;
    _level = level;
    result = null;
    progress = null;
    cancelling = false;
    running = true;
    _notify();
    try {
      await _repository.start(ids, level);
      _startedHere = true;
      return StartResult.started;
    } catch (e) {
      // Nothing started: S13 keeps showing what the last run left.
      running = wasRunning;
      result = last;
      _notify();
      return e is PlatformException && e.code == 'busy'
          ? StartResult.busy
          : StartResult.failed;
    }
  }

  /// False for a run that ended while no screen of this process followed it.
  bool get canRetry => _level != null;

  /// "Try again" on S13: the same photos at the same level.
  Future<StartResult> retry() =>
      _level == null ? Future.value(StartResult.failed) : start(_ids, _level!);

  Future<void> cancel() async {
    cancelling = true;
    _notify();
    await _repository.cancel();
  }

  /// Whether the user tapped N04 to open S13; the run is then still going.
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

  /// "Keep originals", or the first agreed trash dialog.
  void dismiss() {
    result = null;
    _notify();
  }

  /// The originals of [result] that may go to the trash: native checks that
  /// each copy is still there and that neither half changed.
  Future<List<int>> originalsToTrash() =>
      _repository.originalsStillPaired(result?.pairs ?? const []);

  void _onEvent(CompressEvent event) {
    switch (event) {
      case CompressProgress():
        running = true;
        progress = event;
        _notify();
      case CompressFinished():
        _end(event);
    }
  }

  void _end(CompressFinished end) {
    running = false;
    cancelling = false;
    progress = null;
    result = end.stop == CompressStop.cancelled && end.pairs.isEmpty
        ? null
        : end;
    if (_startedHere && end.pairs.isNotEmpty) {
      _analytics?.compressCompleted(
        _level!.name,
        end.pairs.length,
        originalBytes,
        copyBytes,
      );
    }
    _startedHere = false;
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
