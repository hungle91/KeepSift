import 'package:flutter/widgets.dart';

import '../data/core_api.g.dart';
import '../data/permission_repository.dart';

/// Photo and video access for every screen (SYSTEM_DESIGN §7.1, §9), or audio
/// access for the audio category (§5.1), read again whenever the app comes
/// back, since the user may change it in settings.
class MediaPermissionViewModel extends ChangeNotifier {
  MediaPermissionViewModel(PermissionRepository permissions)
    : this._(
        permissions,
        permissions.media,
        permissions.requestMedia,
        permissions.mediaNeedsSettings,
      );

  /// Never [MediaPermission.limited]; only settings can grant it once
  /// permanently denied.
  MediaPermissionViewModel.audio(PermissionRepository permissions)
    : this._(
        permissions,
        permissions.audio,
        permissions.requestAudio,
        () async =>
            await permissions.audio() == MediaPermission.permanentlyDenied,
      );

  MediaPermissionViewModel._(
    this._permissions,
    this._read,
    this._request,
    this._needsSettings,
  ) {
    _lifecycle = AppLifecycleListener(onResume: refresh);
  }

  final PermissionRepository _permissions;
  final Future<MediaPermission> Function() _read;
  final Future<MediaPermission> Function() _request;
  final Future<bool> Function() _needsSettings;
  late final AppLifecycleListener _lifecycle;
  var _disposed = false;

  /// Null until read; a failed read keeps the last state, or is denied when
  /// there is none.
  MediaPermission? state;

  Future<void> refresh() => _update(_read);

  /// "Grant access" and "Allow all": the system dialog, or the app's settings
  /// page once the system no longer offers more than it gave.
  Future<void> grant() async {
    // Read again: a cached state may predate the last refusal.
    await refresh();
    final settings = await _needsSettings().catchError((_) => false);
    if (settings) {
      // The state is read again when the user comes back from settings.
      try {
        await _permissions.openAppSettings();
      } catch (_) {}
      return;
    }
    await _update(_request);
  }

  Future<void> _update(Future<MediaPermission> Function() read) async {
    final MediaPermission next;
    try {
      next = await read();
    } catch (_) {
      // No state yet: "denied" lets S02 offer "Allow" instead of waiting forever.
      if (_disposed || state != null) return;
      state = MediaPermission.denied;
      notifyListeners();
      return;
    }
    if (_disposed || next == state) return;
    state = next;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _lifecycle.dispose();
    super.dispose();
  }
}
