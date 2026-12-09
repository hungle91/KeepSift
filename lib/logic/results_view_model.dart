import 'dart:async';

import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import 'scan_view_model.dart';
import 'what_if.dart' as what_if;

enum ResultsStatus { loading, failed, empty, ready }

enum ResultFilter { all, exact, burst }

/// The list a selection and a cleanup belong to: S04's groups, or the similar ones.
enum ResultsScope { listed, similar }

/// A duplicate, burst or similar group with the details of its photos.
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

/// What S04 and the similar list show and what the user has picked there (SCREENS S04). Lives above the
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

  /// The groups S04 lists: identical and burst ones.
  List<ResultGroup> get groups => _groups.where(_listed).toList();

  /// The groups of the full-library scan, for their own list; none of them is selected at first.
  List<ResultGroup> get similarGroups =>
      _groups.where((g) => !_listed(g)).toList();

  static bool _listed(ResultGroup g) => g.type != GroupType.similar;

  ResultsStatus get status => _statusOf(groups);

  ResultsStatus get similarStatus => _statusOf(similarGroups);

  /// Whether S05 can look a group up, of any type.
  ResultsStatus get groupsStatus => _statusOf(_groups);

  ResultsStatus _statusOf(List<ResultGroup> shown) {
    if (_readFailed || _scan.loadFailed) return ResultsStatus.failed;
    if (!_scan.resultLoaded || _reading) return ResultsStatus.loading;
    return shown.isEmpty ? ResultsStatus.empty : ResultsStatus.ready;
  }

  List<ResultGroup> get visibleGroups => switch (filter) {
    ResultFilter.all => groups,
    ResultFilter.exact => _of(GroupType.exact),
    ResultFilter.burst => _of(GroupType.burst),
  };

  List<ResultGroup> _of(GroupType type) => [
    for (final g in _groups)
      if (g.type == type) g,
  ];

  /// Of the groups S04 lists, not of the stored result: similar groups and groups with a
  /// photo gone from the index are not in it.
  int get bytesReclaimable =>
      groups.fold(0, (sum, g) => sum + g.bytesReclaimable);

  int get similarBytes =>
      similarGroups.fold(0, (sum, g) => sum + g.bytesReclaimable);

  int get scannedCount => _source?.scannedCount ?? 0;
  int get skippedCount => _source?.skippedCount ?? 0;

  int get selectedCount => selectedCountIn(ResultsScope.listed);

  List<int> get selectedIds => selectedIdsIn(ResultsScope.listed);

  int get selectedBytes => selectedBytesIn(ResultsScope.listed);

  /// What a cleanup of one list acts on: the photos of the other list that are
  /// selected stay out of it, so the user never deletes what the screen hides.
  int selectedCountIn(ResultsScope scope) => _sizesIn(scope).length;

  List<int> selectedIdsIn(ResultsScope scope) => [..._sizesIn(scope).keys];

  int selectedBytesIn(ResultsScope scope) =>
      what_if.selectedBytes(_sizesIn(scope).values);

  Map<int, int> _sizesIn(ResultsScope scope) {
    final sizes = {
      for (final g in scope == ResultsScope.listed ? groups : similarGroups)
        for (final item in g.removable) item.id: item.sizeBytes,
    };
    return {
      for (final id in _selected)
        if (sizes.containsKey(id)) id: sizes[id]!,
    };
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
    final wanted = result?.groups ?? <DupGroup>[];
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
