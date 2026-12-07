import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/cleanup_repository.dart';
import '../data/core_api.g.dart';

/// How the first system dialog ended.
enum CleanupStart { confirmed, cancelled, nothing, failed }

/// One cleanup: the selection moved to the trash in batches, one system dialog
/// each (SYSTEM_DESIGN §5.4). S04 or S05 starts it; S09 shows it from the first
/// agreed dialog on.
class CleanupViewModel extends ChangeNotifier {
  CleanupViewModel(this._repository, {required this.onRemoved});

  /// MediaStore takes at most this many ids per request (SYSTEM_DESIGN §5.4).
  static const batchSize = 2000;

  final CleanupRepository _repository;

  /// The ids of a batch that left the library: moved, or already gone.
  final void Function(List<int> ids) onRemoved;

  var _disposed = false;

  final doneIds = <int>[];
  final failedIds = <int>[];
  var doneBytes = 0;

  /// Batches after the first agreed one are still to run; S09 shows loading.
  var running = false;

  /// A dialog may be open; S09's buttons are off.
  var busy = false;

  /// Ends with the first dialog the user answers; the batches after it run on
  /// while S09 shows [running].
  Future<CleanupStart> start(List<int> ids) async {
    busy = true;
    _notify();
    final batches = _batches(ids);
    for (var i = 0; i < batches.length; i++) {
      final CleanupOutcome? outcome;
      try {
        outcome = await _repository.trash(batches[i]);
      } catch (_) {
        _idle();
        return CleanupStart.failed;
      }
      if (outcome == null) {
        _idle();
        return CleanupStart.cancelled;
      }
      _apply(batches[i], outcome);
      // No dialog opened: every id of the batch was gone already.
      if (outcome.doneIds.isEmpty && outcome.failedIds.isEmpty) continue;
      running = true;
      _notify();
      unawaited(_runRest(batches.skip(i + 1)));
      return CleanupStart.confirmed;
    }
    _idle();
    return CleanupStart.nothing;
  }

  /// A dismissed dialog stops the batches after it (SYSTEM_DESIGN §5.4); an
  /// error fails only its own batch.
  Future<void> _runRest(Iterable<List<int>> batches) async {
    var stopped = false;
    for (final batch in batches) {
      if (stopped) {
        failedIds.addAll(batch);
        continue;
      }
      try {
        final outcome = await _repository.trash(batch);
        if (outcome == null) {
          stopped = true;
          failedIds.addAll(batch);
        } else {
          _apply(batch, outcome);
        }
      } catch (_) {
        failedIds.addAll(batch);
      }
      _notify();
    }
    running = false;
    _idle();
  }

  /// "Retry N items" on S09. A dismissed dialog stops it and leaves the rest
  /// failed, as before.
  Future<void> retry() async {
    if (busy || failedIds.isEmpty) return;
    busy = true;
    _notify();
    for (final batch in _batches([...failedIds])) {
      try {
        final outcome = await _repository.trash(batch);
        if (outcome == null) break;
        final retried = batch.toSet();
        failedIds.removeWhere(retried.contains);
        _apply(batch, outcome);
      } catch (_) {
        // The batch stays failed.
      }
      _notify();
    }
    _idle();
  }

  void _idle() {
    busy = false;
    _notify();
  }

  static List<List<int>> _batches(List<int> ids) => [
    for (var i = 0; i < ids.length; i += batchSize)
      ids.sublist(i, min(i + batchSize, ids.length)),
  ];

  void _apply(List<int> batch, CleanupOutcome outcome) {
    doneIds.addAll(outcome.doneIds);
    failedIds.addAll(outcome.failedIds);
    doneBytes += outcome.doneBytes;
    final failed = outcome.failedIds.toSet();
    onRemoved([
      for (final id in batch)
        if (!failed.contains(id)) id,
    ]);
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
