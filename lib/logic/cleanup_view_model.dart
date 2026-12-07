import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/cleanup_repository.dart';
import '../data/core_api.g.dart';
import '../data/storage_repository.dart';

/// How the first system dialog ended.
enum CleanupStart { confirmed, cancelled, nothing, failed }

enum CleanupAction { trash, deletePermanently }

/// How an undo ended: [restored] once the first dialog was agreed to.
enum UndoEnd { cancelled, failed, restored }

/// How an undo ended, with the ids it [restored] and those [left] in the trash.
typedef Undone = ({UndoEnd end, int restored, int left});

/// One cleanup: the selection moved to the trash or deleted in batches, one
/// system dialog each (SYSTEM_DESIGN §5.4). S04 or S05 starts it; S09 shows it
/// from the first agreed dialog on.
class CleanupViewModel extends ChangeNotifier {
  CleanupViewModel(
    this._repository,
    this._storage, {
    required this.action,
    required this.onRemoved,
    required this.onRestored,
  });

  /// MediaStore takes at most this many ids per request (SYSTEM_DESIGN §5.4).
  static const batchSize = 2000;

  final CleanupRepository _repository;
  final StorageRepository _storage;

  /// Read from the system once a deletion ends, never added up from
  /// [doneBytes]. Null before that, after trashing, or when the read fails.
  StorageSummary? storageAfter;

  /// Every batch and every retry of this cleanup does this.
  final CleanupAction action;

  /// The ids of a batch that left the library: moved, or already gone.
  final void Function(List<int> ids) onRemoved;

  /// After an undo: the ids [onRemoved] dropped that are still out of the
  /// library.
  final void Function(List<int> gone) onRestored;

  final _removedIds = <int>[];

  var _disposed = false;

  final doneIds = <int>[];
  final failedIds = <int>[];
  var doneBytes = 0;

  /// Batches after the first agreed one are still to run; S09 shows loading.
  var running = false;

  /// A dialog may be open; S09's buttons are off.
  var busy = false;

  /// Undo batches after the first agreed one are still to run; S09 shows
  /// loading.
  var restoring = false;

  /// Ends with the first dialog the user answers; the batches after it run on
  /// while S09 shows [running].
  Future<CleanupStart> start(List<int> ids) async {
    busy = true;
    _notify();
    final batches = batchesOf(ids);
    for (var i = 0; i < batches.length; i++) {
      final CleanupOutcome? outcome;
      try {
        outcome = await _run(batches[i]);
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
        final outcome = await _run(batch);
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
    if (action == CleanupAction.deletePermanently) await _readStorage();
    running = false;
    _idle();
  }

  /// "Retry N items" on S09. A dismissed dialog stops it and leaves the rest
  /// failed, as before.
  Future<void> retry() async {
    if (busy || failedIds.isEmpty) return;
    busy = true;
    _notify();
    for (final batch in batchesOf([...failedIds])) {
      try {
        final outcome = await _run(batch);
        if (outcome == null) break;
        final retried = batch.toSet();
        failedIds.removeWhere(retried.contains);
        _apply(batch, outcome);
      } catch (_) {
        // The batch stays failed.
      }
      _notify();
    }
    if (action == CleanupAction.deletePermanently) await _readStorage();
    _idle();
  }

  /// "Undo" on S09: moves [doneIds] out of the trash, one dialog per batch. A
  /// dismissed or failed first batch changes nothing; after it, a dismissed
  /// batch leaves it and the rest in the trash, and an error only its own.
  Future<Undone> undo() async {
    if (busy) return (end: UndoEnd.cancelled, restored: 0, left: 0);
    busy = true;
    _notify();
    final restored = <int>{};
    final left = <int>[];
    final batches = batchesOf(doneIds);
    for (var i = 0; i < batches.length; i++) {
      final CleanupOutcome? outcome;
      try {
        outcome = await _repository.restore(batches[i]);
      } catch (_) {
        if (i == 0) return _undone(UndoEnd.failed);
        left.addAll(batches[i]);
        continue;
      }
      if (outcome == null) {
        if (i == 0) return _undone(UndoEnd.cancelled);
        left.addAll(batches.skip(i).expand((b) => b));
        break;
      }
      restored.addAll(outcome.doneIds);
      left.addAll(outcome.failedIds);
      if (i == 0 && batches.length > 1) {
        restoring = true;
        _notify();
      }
    }
    restoring = false;
    onRestored([
      for (final id in _removedIds)
        if (!restored.contains(id)) id,
    ]);
    return _undone(
      UndoEnd.restored,
      restored: restored.length,
      left: left.length,
    );
  }

  Undone _undone(UndoEnd end, {int restored = 0, int left = 0}) {
    _idle();
    return (end: end, restored: restored, left: left);
  }

  void _idle() {
    busy = false;
    _notify();
  }

  /// Before S09 leaves loading, so the free space shows with the result.
  Future<void> _readStorage() async {
    try {
      storageAfter = await _storage.summary();
    } catch (_) {
      // An older figure would show less free space than there is.
      storageAfter = null;
    }
  }

  Future<CleanupOutcome?> _run(List<int> batch) => switch (action) {
    CleanupAction.trash => _repository.trash(batch),
    CleanupAction.deletePermanently => _repository.deletePermanently(batch),
  };

  static List<List<int>> batchesOf(List<int> ids) => [
    for (var i = 0; i < ids.length; i += batchSize)
      ids.sublist(i, min(i + batchSize, ids.length)),
  ];

  void _apply(List<int> batch, CleanupOutcome outcome) {
    doneIds.addAll(outcome.doneIds);
    failedIds.addAll(outcome.failedIds);
    doneBytes += outcome.doneBytes;
    final failed = outcome.failedIds.toSet();
    final removed = [
      for (final id in batch)
        if (!failed.contains(id)) id,
    ];
    _removedIds.addAll(removed);
    onRemoved(removed);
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
