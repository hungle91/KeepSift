import 'core_api.g.dart';

class PermissionRepository {
  PermissionRepository(this._api);

  final PermissionHostApi _api;

  Future<MediaPermission> media() => _api.mediaPermission();

  Future<MediaPermission> requestMedia() => _api.requestMediaPermission();

  Future<bool> mediaNeedsSettings() => _api.mediaNeedsSettings();

  Future<MediaPermission> audio() => _api.audioPermission();

  Future<MediaPermission> requestAudio() => _api.requestAudioPermission();

  Future<NotificationPermission> notification() =>
      _api.notificationPermission();

  Future<NotificationPermission> requestNotification() =>
      _api.requestNotificationPermission();

  /// ACCESS_MEDIA_LOCATION, which keeps the shooting location in a compressed copy.
  Future<MediaPermission> mediaLocation() => _api.mediaLocationPermission();

  Future<MediaPermission> requestMediaLocation() =>
      _api.requestMediaLocationPermission();

  Future<void> openAppSettings() => _api.openAppSettings();
}
