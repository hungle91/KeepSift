import 'package:flutter/widgets.dart';

import '../data/core_api.g.dart';
import '../data/permission_repository.dart';

/// Photo and video access for every screen (SYSTEM_DESIGN §7.1, §9), read again
/// whenever the app comes back, since the user may change it in settings.
class MediaPermissionViewModel extends ChangeNotifier {
  MediaPermissionViewModel(this._permissions) {
    _lifecycle = AppLifecycleListener(onResume: refresh);
  }

  final PermissionRepository _permissions;
  late final AppLifecycleListener _lifecycle;
  var _disposed = false;

  /// Null until read; a failed read keeps the last state, or is denied when
  /// there is none.
  MediaPermission? state;

  Future<void> refresh() => _update(_permissions.media);

  /// "Grant access" and "Allow all": the system dialog, or the app's settings
  /// page once the system no longer offers more than it gave.
  Future<void> grant() async {
    // Read again: a cached state may predate the last refusal.
    await refresh();
    final settings = await _permissions.mediaNeedsSettings().catchError(
      (_) => false,
    );
    if (settings) {
      // The state is read again when the user comes back from settings.
      try {
        await _permissions.openAppSettings();
      } catch (_) {}
      return;
    }
    await _update(_permissions.requestMedia);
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
