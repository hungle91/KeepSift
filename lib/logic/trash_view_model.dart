import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/cleanup_repository.dart';
import '../data/core_api.g.dart';
import 'media_permission_view_model.dart';

enum TrashStatus { loading, failed, empty, ready }

/// Whole days until the system deletes an item, rounded up and at least one,
/// so an item past its expiry that the system has not removed yet reads as one.
int daysLeft(int expiresAtMillis, DateTime now) => max(
  1,
  ((expiresAtMillis - now.millisecondsSinceEpoch) / Duration.millisecondsPerDay)
      .ceil(),
);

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
