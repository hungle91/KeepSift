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
  final Map<String, String> reasonParams;
  final int bytesReclaimable;

  MediaItem get keeper => items.first;
  Iterable<MediaItem> get removable => items.skip(1);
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
  var _sourceKnown = false;
  var _reading = false;
  var _readFailed = false;
  var _seenLoaded = false;
  var _seenLoadFailed = false;
  var _generation = 0;

  var _groups = <ResultGroup>[];
  var _keepers = <int>{};
  final _selected = <int>{};

  var filter = ResultFilter.all;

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
    if (_scan.resultLoaded &&
        (!_sourceKnown || !identical(_scan.result, _source))) {
      _sourceKnown = true;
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
