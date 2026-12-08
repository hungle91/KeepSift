import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import 'scan_view_model.dart';
import 'what_if.dart' as what_if;

enum ResultsStatus { loading, failed, empty, ready }

enum ResultFilter { all, exact, burst }

/// A duplicate or burst group with the details of its photos.
class ResultGroup {
  ResultGroup({
    required this.id,
    required this.type,
    required this.items,
    required this.reasonCode,
    required this.reasonParams,
    required this.bytesReclaimable,
  });

  final int id;
  final GroupType type;

  /// The kept photo first, then the rest in the order native sent them.
  final List<MediaItem> items;
  final String reasonCode;
  Map<String, String> reasonParams;
  int bytesReclaimable;

  /// True once the user picked another keeper: the reason code then describes
  /// a photo that is no longer kept.
  var keeperChanged = false;

  MediaItem get keeper => items.first;
  Iterable<MediaItem> get removable => items.skip(1);

  void _keep(MediaItem item) {
    items
      ..remove(item)
      ..insert(0, item);
    _sumRemovable();
    keeperChanged = true;
  }

  /// Removes [gone]; false when the group should go: one photo left, or the
  /// kept one gone.
  bool _survives(Set<int> gone) {
    if (gone.contains(keeper.id)) return false;
    items.removeWhere((i) => gone.contains(i.id));
    if (items.length < 2) return false;
    _sumRemovable();
    if (reasonParams.containsKey('count')) {
      reasonParams = {...reasonParams, 'count': '${items.length}'};
    }
    return true;
  }

  void _sumRemovable() =>
      bytesReclaimable = removable.fold(0, (sum, i) => sum + i.sizeBytes);

  ResultGroup _copy() => ResultGroup(
    id: id,
    type: type,
    items: [...items],
    reasonCode: reasonCode,
    reasonParams: reasonParams,
    bytesReclaimable: bytesReclaimable,
  )..keeperChanged = keeperChanged;
}

/// S04 as it was before a cleanup, for [ResultsViewModel.restore].
class ResultsSnapshot {
  ResultsSnapshot._(this._source, this._groups, this._selected);

  final ScanResult? _source;
  final List<ResultGroup> _groups;
  final Set<int> _selected;
}

/// What S04 shows and what the user has picked there (SCREENS S04). Lives above the
/// routes so S05 and S07 can add to the same selection.
class ResultsViewModel extends ChangeNotifier {
  ResultsViewModel(this._scan, this._media) {
    _scan.addListener(_onScan);
    _onScan();
  }

  final ScanViewModel _scan;
  final MediaRepository _media;
  var _disposed = false;

  ScanResult? _source;
  var _seenScans = 0;
  var _reading = false;
  var _readFailed = false;
  var _seenLoaded = false;
  var _seenLoadFailed = false;
  var _generation = 0;

  var _groups = <ResultGroup>[];
  var _keepers = <int>{};
  final _selected = <int>{};

  var filter = ResultFilter.all;

  /// A cleanup dialog is open over S04; the ad slot stays away meanwhile.
  bool get cleaning => _cleaning;
  var _cleaning = false;

  set cleaning(bool value) {
    if (_cleaning == value) return;
    _cleaning = value;
    notifyListeners();
  }

  List<ResultGroup> get groups => _groups;

  ResultsStatus get status {
    if (_readFailed || _scan.loadFailed) return ResultsStatus.failed;
    if (!_scan.resultLoaded || _reading) return ResultsStatus.loading;
    return _groups.isEmpty ? ResultsStatus.empty : ResultsStatus.ready;
  }

  List<ResultGroup> get visibleGroups => switch (filter) {
    ResultFilter.all => _groups,
    ResultFilter.exact => _of(GroupType.exact),
    ResultFilter.burst => _of(GroupType.burst),
  };

  List<ResultGroup> _of(GroupType type) => [
    for (final g in _groups)
      if (g.type == type) g,
  ];

  /// Of the groups shown, not of the stored result: similar groups and groups with a
  /// photo gone from the index are not in it.
  int get bytesReclaimable =>
      _groups.fold(0, (sum, g) => sum + g.bytesReclaimable);

  int get scannedCount => _source?.scannedCount ?? 0;
  int get skippedCount => _source?.skippedCount ?? 0;

  int get selectedCount => _selected.length;

  List<int> get selectedIds => [..._selected];

  int get selectedBytes => what_if.selectedBytes(_sizesOfSelected());

  Iterable<int> _sizesOfSelected() {
    final sizes = {
      for (final g in _groups)
        for (final item in g.removable) item.id: item.sizeBytes,
    };
    return _selected.map((id) => sizes[id]!);
  }

  /// All but the kept photo, and never a photo another group keeps, so the
  /// selection holds no kept photo even if native ever put one in two groups.
  Iterable<int> _selectable(ResultGroup group) =>
      group.removable.map((i) => i.id).where((id) => !_keepers.contains(id));

  bool isSelected(int mediaId) => _selected.contains(mediaId);

  bool groupChecked(ResultGroup group) {
    final ids = _selectable(group);
    return ids.isNotEmpty && ids.every(_selected.contains);
  }

  void toggleGroup(ResultGroup group) {
    final ids = _selectable(group);
    if (groupChecked(group)) {
      _selected.removeAll(ids);
    } else {
      _selected.addAll(ids);
    }
    _notify();
  }

  ResultGroup? groupById(int id) =>
      _groups.where((g) => g.id == id).firstOrNull;

  void toggle(int mediaId) {
    if (!_selected.remove(mediaId)) _selected.add(mediaId);
    _notify();
  }

  /// [mediaId] becomes the kept photo and leaves the selection; the old keeper
  /// stays unselected until the user picks it.
  void setKeeper(ResultGroup group, int mediaId) {
    final item = group.removable.where((i) => i.id == mediaId).firstOrNull;
    if (item == null) return;
    group._keep(item);
    _keepers = {for (final g in _groups) g.keeper.id};
    _selected.remove(mediaId);
    _notify();
  }

  /// Drops [ids] that left the library in a cleanup. The kept photos the user
  /// picked and the rest of the selection stay, except photos of a group that
  /// went with them; S02 reads the shrunk result.
  void removeItems(List<int> ids) {
    final gone = ids.toSet();
    _groups = [
      for (final g in _groups)
        if (g._survives(gone)) g,
    ];
    _keepers = {for (final g in _groups) g.keeper.id};
    // A group whose kept photo went elsewhere (S07) drops out; its photos may
    // now be the last copy, so they must not stay selected out of sight.
    _selected.retainAll({for (final g in _groups) ..._selectable(g)});
    _notify();
    unawaited(_scan.refresh());
  }

  /// Taken before a cleanup, which changes the groups in place.
  ResultsSnapshot snapshot() => ResultsSnapshot._(
    _source,
    [for (final g in _groups) g._copy()],
    {..._selected},
  );

  /// After an undo: back to [before], without [gone], the ids still out of the
  /// library. A newer scan result read since stays as it is.
  void restore(ResultsSnapshot before, {required Iterable<int> gone}) {
    if (identical(before._source, _source)) {
      _groups = [for (final g in before._groups) g._copy()];
      _selected
        ..clear()
        ..addAll(before._selected);
    }
    removeItems(gone.toList());
  }

  /// After a restore on S10, which has no snapshot: native put the groups of
  /// the restored photos back in the stored result, so S04 reads it as a new
  /// one. The kept photos and the selection the user set go.
  Future<void> reload() async {
    final before = _scan.result;
    await _scan.refresh();
    // A failed read keeps the last result: nothing new to show.
    if (identical(before, _scan.result)) return;
    _source = _scan.result;
    await _read(_source);
  }

  /// After [ResultsStatus.failed]: reads the result again.
  void retry() {
    if (_scan.loadFailed) {
      unawaited(_scan.load());
    } else {
      unawaited(_read(_source));
    }
  }

  void setFilter(ResultFilter value) {
    if (filter == value) return;
    filter = value;
    _notify();
  }

  void _onScan() {
    final changed =
        _scan.resultLoaded != _seenLoaded ||
        _scan.loadFailed != _seenLoadFailed;
    _seenLoaded = _scan.resultLoaded;
    _seenLoadFailed = _scan.loadFailed;
    if (_scan.resultLoaded && _scan.resultScans != _seenScans) {
      _seenScans = _scan.resultScans;
      _source = _scan.result;
      _read(_source);
    } else if (changed) {
      _notify();
    }
  }

  Future<void> _read(ScanResult? result) async {
    final generation = ++_generation;
    _readFailed = false;
    final wanted = [
      for (final g in result?.groups ?? <DupGroup>[])
        if (g.type != GroupType.similar) g,
    ];
    if (wanted.isEmpty) {
      _reading = false;
      _apply(const [], const {});
      return;
    }
    _reading = true;
    _notify();
    try {
      final items = await _media.items([
        for (final g in wanted) ...g.memberIds,
      ]);
      if (generation != _generation) return;
      final byId = {for (final i in items) i.id: i};
      _reading = false;
      _apply(wanted, byId);
    } catch (_) {
      if (generation != _generation) return;
      _reading = false;
      _readFailed = true;
      _notify();
    }
  }

  void _apply(List<DupGroup> wanted, Map<int, MediaItem> byId) {
    _groups = [
      for (final g in wanted)
        if (g.memberIds.every(byId.containsKey) &&
            g.memberIds.contains(g.keepId))
          ResultGroup(
            id: g.groupId,
            type: g.type,
            items: [
              byId[g.keepId]!,
              for (final id in g.memberIds)
                if (id != g.keepId) byId[id]!,
            ],
            reasonCode: g.reasonCode,
            reasonParams: g.reasonParams,
            bytesReclaimable: g.bytesReclaimable,
          ),
    ];
    _keepers = {for (final g in _groups) g.keeper.id};
    _selected
      ..clear()
      ..addAll([
        for (final g in _groups)
          if (g.type == GroupType.exact) ..._selectable(g),
      ]);
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _scan.removeListener(_onScan);
    super.dispose();
  }
}
