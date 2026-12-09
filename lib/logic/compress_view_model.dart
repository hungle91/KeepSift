import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/compress_repository.dart';
import '../data/core_api.g.dart';
import '../data/permission_repository.dart';
import 'media_permission_view_model.dart';

enum CompressTab { notCompressed, compressed }

/// Of the first read of the list to compress.
enum CompressStatus { loading, failed, ready }

enum EstimateState { none, loading, ready, failed }

enum StartResult { started, busy, failed }

/// S12 (SCREENS S12): the photos worth compressing and those already compressed,
/// a page at a time, the level, the picked photos and the estimate for them.
/// One per opening of the screen: the selection is not kept after it closes.
class CompressViewModel extends ChangeNotifier {
  CompressViewModel(
    this._repository,
    this._permissions,
    this._access, {
    this.pageSize = 100,
    this.debounce = const Duration(milliseconds: 400),
  });

  final CompressRepository _repository;
  final PermissionRepository _permissions;
  final MediaPermissionViewModel _access;
  final int pageSize;
  final Duration debounce;

  var _disposed = false;
  var _failed = false;
  var _moreFailed = false;
  Future<void>? _reading;
  Future<void>? _paging;

  /// Bumped by every read from the top; a page begun before it is stale.
  var _generation = 0;

  CompressLevel level = CompressLevel.balanced;
  CompressTab tab = CompressTab.notCompressed;

  /// Null until the first read ends well.
  List<MediaItem>? _candidates;
  ({int size, int id})? _after;
  List<MediaItem> _compressed = const [];
  var _compressedHasMore = false;
  final _selected = <int>{};

  /// Null until read; the banner shows only for a state that is not granted.
  MediaPermission? location;

  CompressStatus get status => _candidates == null
      ? (_failed ? CompressStatus.failed : CompressStatus.loading)
      : CompressStatus.ready;

  List<MediaItem> get candidates => _candidates ?? const [];
  List<MediaItem> get compressed => _compressed;

  /// The filter chips show only once there is something compressed.
  bool get hasCompressed => _compressed.isNotEmpty;

  bool get hasMore =>
      tab == CompressTab.compressed ? _compressedHasMore : _after != null;
  bool get moreFailed => _moreFailed;

  bool get locationMissing =>
      location != null && location != MediaPermission.granted;

  List<int> get selectedIds => [
    for (final i in candidates)
      if (_selected.contains(i.id)) i.id,
  ];
  int get selectedCount => _selected.length;
  bool isSelected(int id) => _selected.contains(id);

  EstimateState estimateState = EstimateState.none;
  CompressEstimate? _estimate;
  CompressEstimate? get estimate => _estimate;
  var _estimateRun = 0;
  Timer? _timer;

  /// Reads the list and the location permission, asking for the latter once
  /// when [ask] (§5.5): with full photo access the system grants it silently.
  Future<void> open({bool ask = false}) async {
    await Future.wait([refresh(), readLocation(ask: ask)]);
  }

  Future<void> readLocation({bool ask = false}) async {
    try {
      var state = await _permissions.mediaLocation();
      if (ask && state != MediaPermission.granted) {
        state = await _permissions.requestMediaLocation();
      }
      location = state;
    } catch (_) {
      // A banner that cannot be checked stays hidden; compressing still works.
      return;
    }
    _notify();
  }

  /// "Allow" in the banner: with limited photo access the full access first,
  /// otherwise the app's settings, where the location can be allowed.
  Future<void> allowLocation() async {
    if (_access.state == MediaPermission.limited) {
      await _access.grant();
      if (_access.state == MediaPermission.granted) {
        await readLocation(ask: true);
      }
      return;
    }
    try {
      await _permissions.openAppSettings();
    } catch (_) {}
  }

  /// Reads from the top again, as many photos as are loaded. What was picked
  /// and is no longer listed, such as a photo just compressed, is dropped.
  /// A failed read keeps the list; only a first read that fails shows
  /// [CompressStatus.failed].
  Future<void> refresh() =>
      _reading ??= _read().whenComplete(() => _reading = null);

  Future<void> _read() async {
    _generation++;
    if (_failed) {
      _failed = false;
      _notify();
    }
    try {
      final limit = max(pageSize, candidates.length);
      final listed = await _candidatePage(null, limit);
      final done = await _compressedPage(
        null,
        max(pageSize, _compressed.length),
      );
      if (_disposed) return;
      _candidates = listed.items;
      _after = listed.after;
      _compressed = done;
      _compressedHasMore = done.length >= pageSize;
      _moreFailed = false;
      final before = _selected.length;
      _selected.retainAll(listed.items.map((i) => i.id));
      if (_selected.length != before) _scheduleEstimate();
    } catch (_) {
      if (_disposed) return;
      if (_candidates == null) _failed = true;
    }
    _notify();
  }

  /// A page can come back empty when its motion photos were left out; the
  /// next one is asked for until a photo or the end.
  Future<({List<MediaItem> items, ({int size, int id})? after})> _candidatePage(
    ({int size, int id})? after,
    int limit,
  ) async {
    var from = after;
    final items = <MediaItem>[];
    do {
      final page = await _repository.candidates(
        afterSize: from?.size,
        afterId: from?.id,
        limit: limit,
      );
      items.addAll(page.items);
      from = page.afterSize == null || page.afterId == null
          ? null
          : (size: page.afterSize!, id: page.afterId!);
    } while (items.isEmpty && from != null);
    return (items: items, after: from);
  }

  /// Never throws: a list of compressed photos that cannot be read reads as none.
  Future<List<MediaItem>> _compressedPage(int? afterId, int limit) async {
    try {
      return await _repository.compressed(afterId: afterId, limit: limit);
    } catch (_) {
      return const [];
    }
  }

  Future<void> loadMore() =>
      _paging ??= _more().whenComplete(() => _paging = null);

  Future<void> _more() async {
    final generation = _generation;
    _moreFailed = false;
    try {
      if (tab == CompressTab.compressed) {
        final page = await _repository.compressed(
          afterId: _compressed.last.id,
          limit: pageSize,
        );
        if (generation != _generation) return;
        _compressed = [..._compressed, ...page];
        _compressedHasMore = page.length >= pageSize;
      } else if (_after case final after?) {
        final page = await _candidatePage(after, pageSize);
        if (generation != _generation) return;
        _candidates = [...candidates, ...page.items];
        _after = page.after;
      }
    } catch (_) {
      if (generation != _generation) return;
      _moreFailed = true;
    }
    _notify();
  }

  void setTab(CompressTab next) {
    if (tab == next) return;
    tab = next;
    _moreFailed = false;
    _notify();
  }

  void setLevel(CompressLevel next) {
    if (level == next) return;
    level = next;
    _scheduleEstimate();
  }

  void toggle(int id) {
    if (!_selected.remove(id)) _selected.add(id);
    _scheduleEstimate();
  }

  void retryEstimate() => _scheduleEstimate();

  /// Asks again after a pause, so a run of taps is one question; an answer to
  /// an earlier question is dropped.
  void _scheduleEstimate() {
    _timer?.cancel();
    final run = ++_estimateRun;
    _estimate = null;
    if (_selected.isEmpty) {
      estimateState = EstimateState.none;
      return _notify();
    }
    estimateState = EstimateState.loading;
    _notify();
    _timer = Timer(debounce, () => _estimateNow(run));
  }

  Future<void> _estimateNow(int run) async {
    final EstimateState next;
    CompressEstimate? result;
    try {
      result = await _repository.estimate(selectedIds, level);
      next = EstimateState.ready;
    } catch (_) {
      if (_disposed || run != _estimateRun) return;
      estimateState = EstimateState.failed;
      return _notify();
    }
    if (_disposed || run != _estimateRun) return;
    _estimate = result;
    estimateState = next;
    _notify();
  }

  /// The "Compress N photos" button. Progress and the end are S13's.
  Future<StartResult> start() async {
    try {
      await _repository.start(selectedIds, level);
      return StartResult.started;
    } on PlatformException catch (e) {
      return e.code == 'busy' ? StartResult.busy : StartResult.failed;
    } catch (_) {
      return StartResult.failed;
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
