import 'core_api.g.dart';

class PermissionRepository {
  PermissionRepository(this._api);

  final PermissionHostApi _api;

  Future<MediaPermission> media() => _api.mediaPermission();

  Future<MediaPermission> requestMedia() => _api.requestMediaPermission();

  Future<bool> mediaNeedsSettings() => _api.mediaNeedsSettings();

  Future<NotificationPermission> notification() =>
      _api.notificationPermission();

  Future<NotificationPermission> requestNotification() =>
      _api.requestNotificationPermission();

  Future<void> openAppSettings() => _api.openAppSettings();
}
