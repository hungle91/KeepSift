import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/cleanup_repository.dart';
import '../data/core_api.g.dart';
import 'cleanup_view_model.dart';
import 'media_permission_view_model.dart';

enum TrashStatus { loading, failed, empty, ready }

/// Whole days until the system deletes an item, rounded up and at least one,
/// so an item past its expiry that the system has not removed yet reads as one.
int daysLeft(int expiresAtMillis, DateTime now) => max(
  1,
  ((expiresAtMillis - now.millisecondsSinceEpoch) / Duration.millisecondsPerDay)
      .ceil(),
);

/// What a restore or delete of the selection did: [doneBytes] as native
/// counted them, and how many items [failed], refused by the system or in a
/// batch that threw.
typedef TrashOutcome = ({List<int> doneIds, int doneBytes, int failed});

/// What the system trash holds (SCREENS S10). At the app root so the trash card
/// on S02 (#54) can share the total.
class TrashViewModel extends ChangeNotifier {
  TrashViewModel(this._repository, this._access) {
    _access.addListener(_onAccess);
  }

  final CleanupRepository _repository;
  final MediaPermissionViewModel _access;
  var _disposed = false;
  var _failed = false;
  MediaPermission? _seenAccess;
  Future<void>? _reading;

  /// Null until the first read ends well. The latest moved first.
  List<TrashItem>? _items;

  List<TrashItem> get items => _items ?? const [];

  int get heldBytes => items.fold(0, (sum, i) => sum + i.sizeBytes);

  /// What the user picked to restore or delete. A read drops the ids that
  /// left the trash and never adds one, so nothing unseen is ever selected.
  final _selected = <int>{};

  bool isSelected(int id) => _selected.contains(id);

  int get selectedCount => _selected.length;

  int get selectedBytes => items
      .where((i) => _selected.contains(i.id))
      .fold(0, (sum, i) => sum + i.sizeBytes);

  bool get allSelected => items.isNotEmpty && _selected.length == items.length;

  /// A restore or delete runs, perhaps with its dialog open: the selection is
  /// what the dialogs ask for, so it holds still.
  var busy = false;

  void toggle(int id) {
    if (busy) return;
    if (!_selected.remove(id)) _selected.add(id);
    _notify();
  }

  /// Out of the trash, one system dialog per batch (SYSTEM_DESIGN §5.4).
  Future<TrashOutcome> restoreSelected() => _act(_repository.restore);

  /// Deleted for good, as [restoreSelected].
  Future<TrashOutcome> deleteSelected() => _act(_repository.deletePermanently);

  /// A dismissed dialog or a batch that throws ends the run. What was done
  /// leaves the selection; the rest stays picked for another try.
  Future<TrashOutcome> _act(
    Future<CleanupOutcome?> Function(List<int> ids) run,
  ) async {
    final doneIds = <int>[];
    var doneBytes = 0;
    var failed = 0;
    if (busy) return (doneIds: doneIds, doneBytes: 0, failed: 0);
    busy = true;
    _notify();
    // As listed, so the dialogs follow the order on screen.
    var ids = [
      for (final item in items)
        if (_selected.contains(item.id)) item.id,
    ];
    try {
      // What another app restored since the last read is in the library
      // again, and a delete would take it from there for good.
      final inTrash = {
        for (final item in await _repository.trashItems()) item.id,
      };
      ids = ids.where(inTrash.contains).toList();
    } catch (_) {
      failed = ids.length;
      ids = const [];
    }
    for (final batch in CleanupViewModel.batchesOf(ids)) {
      final CleanupOutcome? outcome;
      try {
        outcome = await run(batch);
      } catch (_) {
        failed += batch.length;
        break;
      }
      if (outcome == null) break;
      doneIds.addAll(outcome.doneIds);
      doneBytes += outcome.doneBytes;
      failed += outcome.failedIds.length;
    }
    _selected.removeAll(doneIds);
    busy = false;
    // A read begun while a dialog was open may predate what it did.
    await _reading;
    await refresh();
    return (doneIds: doneIds, doneBytes: doneBytes, failed: failed);
  }

  /// Picks every item, or none once all are picked.
  void toggleAll() {
    if (busy) return;
    if (allSelected) {
      _selected.clear();
    } else {
      _selected.addAll(items.map((i) => i.id));
    }
    _notify();
  }

  TrashStatus get status => switch (_items) {
    null => _failed ? TrashStatus.failed : TrashStatus.loading,
    [] => TrashStatus.empty,
    _ => TrashStatus.ready,
  };

  /// A failed read keeps the last list; only a first read that fails shows it.
  Future<void> refresh() =>
      _reading ??= _read().whenComplete(() => _reading = null);

  Future<void> _read() async {
    if (_failed) {
      _failed = false;
      _notify();
    }
    try {
      final items = await _repository.trashItems();
      // Expiry is 30 days after the move, so the latest expiry was moved last.
      _items = [...items]
        ..sort(
          (a, b) => switch ((a.expiresAtMillis, b.expiresAtMillis)) {
            (final x?, final y?) when x != y => y.compareTo(x),
            (null, _?) => 1,
            (_?, null) => -1,
            _ => a.id.compareTo(b.id),
          },
        );
      _selected.retainAll(items.map((i) => i.id));
    } catch (_) {
      _failed = _items == null;
    }
    _notify();
  }

  /// Access decides which items MediaStore shows, so a change reads again.
  void _onAccess() {
    final changed = _seenAccess != _access.state;
    _seenAccess = _access.state;
    if (changed && (_items != null || _failed)) unawaited(refresh());
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _access.removeListener(_onAccess);
    super.dispose();
  }
}
