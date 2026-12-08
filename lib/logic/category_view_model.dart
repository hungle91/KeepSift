import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import '../data/permission_repository.dart';
import 'media_permission_view_model.dart';

enum CategoryStatus { loading, failed, empty, ready }

/// The photos, videos or audio of S07, largest first, read from MediaStore a page at
/// a time (SCREENS S07). At the app root, one per kind, so the selection
/// survives leaving the screen.
class CategoryViewModel extends ChangeNotifier {
  CategoryViewModel(
    this.kind,
    this._media,
    this._access, {
    this.pageSize = 100,
  }) {
    _access.addListener(_onAccess);
  }

  final CategoryKind kind;
  final MediaRepository _media;
  final MediaPermissionViewModel _access;
  final int pageSize;

  var _disposed = false;
  var _failed = false;
  var _hasMore = false;
  var _moreFailed = false;
  MediaPermission? _seenAccess;
  Future<void>? _reading;
  Future<void>? _paging;

  /// Bumped by every read from the top; a page begun before it is stale.
  var _generation = 0;

  /// Null until the first read ends well.
  List<CategoryItem>? _items;
  var _totalCount = 0;
  var _totalBytes = 0;
  final _selected = <int>{};

  List<CategoryItem> get items => _items ?? const [];

  /// The whole category as MediaStore shows it to the app, not just what is loaded.
  int get totalCount => _totalCount;
  int get totalBytes => _totalBytes;

  bool get hasMore => _hasMore;

  /// The last page failed; the list stays, and [loadMore] tries again.
  bool get moreFailed => _moreFailed;

  /// A page is on its way.
  bool get loadingMore => _paging != null;

  /// The ids picked, in list order. Only loaded items can be picked.
  List<int> get selectedIds => [
    for (final i in items)
      if (_selected.contains(i.media.id)) i.media.id,
  ];

  int get selectedCount => _selected.length;

  int get selectedBytes => items
      .where((i) => _selected.contains(i.media.id))
      .fold(0, (sum, i) => sum + i.media.sizeBytes);

  bool isSelected(int id) => _selected.contains(id);

  /// Audio is view only until it can be cleaned up (#126).
  bool get selectable => kind != CategoryKind.audio;

  /// Limited access covers photos and videos, never audio.
  bool get showsLimitedBanner => kind != CategoryKind.audio;

  /// Set when audio access could not be read at all, so the screen shows
  /// "not allowed" rather than grey blocks forever.
  var _accessUnreadable = false;

  /// Whether access hides the list; MediaStore would show only KeepSift's own
  /// files.
  bool get accessDenied => switch (_access.state) {
    MediaPermission.denied || MediaPermission.permanentlyDenied => true,
    null => _accessUnreadable,
    _ => false,
  };

  /// Reads the list once access allows it. Audio access is read first and,
  /// with [ask], asked for once while plainly denied (§5.1).
  Future<void> open({bool ask = false}) async {
    if (kind == CategoryKind.audio) {
      await _access.refresh();
      if (ask && _access.state == MediaPermission.denied) {
        await _access.grant();
      }
      _accessUnreadable = _access.state == null;
      if (_access.state != MediaPermission.granted) return _notify();
    }
    _opened = true;
    if (!accessDenied) await refresh();
  }

  /// The list was asked for at least once; until then access changes read nothing.
  var _opened = false;

  /// The allow-access button: the system dialog or app settings, then a read.
  Future<void> grantAccess() async {
    await _access.grant();
    await open();
  }

  void toggle(int id) {
    if (!_selected.remove(id)) _selected.add(id);
    _notify();
  }

  CategoryStatus get status => switch (_items) {
    null => _failed ? CategoryStatus.failed : CategoryStatus.loading,
    [] => CategoryStatus.empty,
    _ => CategoryStatus.ready,
  };

  /// Reads from the top again, as many items as are loaded, so what the user
  /// picked further down is still checked against MediaStore. A failed read
  /// keeps the list; only a first read that fails shows [CategoryStatus.failed].
  Future<void> refresh() =>
      _reading ??= _read().whenComplete(() => _reading = null);

  Future<void> _read() async {
    _opened = true;
    if (_failed) {
      _failed = false;
      _notify();
    }
    _generation++;
    try {
      final limit = max(pageSize, items.length);
      final page = await _media.categoryPage(kind, limit: limit);
      _items = page.items;
      _totalCount = page.totalCount ?? page.items.length;
      _totalBytes = page.totalBytes ?? 0;
      _hasMore = page.items.length >= limit;
      _moreFailed = false;
      _selected.retainAll(page.items.map((i) => i.media.id));
    } catch (_) {
      _failed = _items == null;
    }
    _notify();
  }

  /// The next page; a page already coming, or the end of the list, is a no-op.
  Future<void> loadMore() {
    if (!_hasMore || items.isEmpty || _reading != null) return Future.value();
    return _paging ??= _readMore().whenComplete(() => _paging = null);
  }

  Future<void> _readMore() async {
    _moreFailed = false;
    _notify();
    final generation = _generation;
    try {
      final page = await _media.categoryPage(
        kind,
        after: items.last,
        limit: pageSize,
      );
      if (generation != _generation) return;
      _items = [...items, ...page.items];
      _hasMore = page.items.length >= pageSize;
    } catch (_) {
      _moreFailed = true;
    }
    _notify();
  }

  /// Drops [ids] that left the library in a cleanup; the totals shrink with them.
  void removeItems(List<int> ids) {
    final gone = ids.toSet();
    final removed = items.where((i) => gone.contains(i.media.id)).toList();
    if (removed.isEmpty) return;
    _items = [
      for (final i in items)
        if (!gone.contains(i.media.id)) i,
    ];
    _selected.removeAll(gone);
    _totalCount -= removed.length;
    _totalBytes -= removed.fold(0, (sum, i) => sum + i.media.sizeBytes);
    _notify();
    // Items are left past the loaded ones: an emptied list would read as an empty category.
    if (_hasMore && items.length < pageSize) unawaited(refresh());
  }

  /// Access decides which items MediaStore shows, so a change reads again,
  /// unless it hides the list.
  void _onAccess() {
    if (_seenAccess == _access.state) return;
    _seenAccess = _access.state;
    _notify();
    if (_opened && !accessDenied) unawaited(refresh());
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

/// The three lists of S07 and the audio access only S07 asks for, kept for the
/// life of the app.
class CategoryViewModels {
  CategoryViewModels(
    MediaRepository media,
    MediaPermissionViewModel access,
    PermissionRepository permissions,
  ) : this._(media, access, MediaPermissionViewModel.audio(permissions));

  CategoryViewModels._(
    MediaRepository media,
    MediaPermissionViewModel access,
    this.audioAccess,
  ) : image = CategoryViewModel(CategoryKind.image, media, access),
      video = CategoryViewModel(CategoryKind.video, media, access),
      audio = CategoryViewModel(CategoryKind.audio, media, audioAccess);

  final CategoryViewModel image;
  final CategoryViewModel video;
  final CategoryViewModel audio;

  /// Read on every resume, but asked for only by S07 for audio (§5.1).
  final MediaPermissionViewModel audioAccess;

  CategoryViewModel of(CategoryKind kind) => switch (kind) {
    CategoryKind.image => image,
    CategoryKind.video => video,
    CategoryKind.audio => audio,
  };

  void dispose() {
    image.dispose();
    video.dispose();
    audio.dispose();
    audioAccess.dispose();
  }
}
