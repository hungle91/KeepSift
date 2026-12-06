import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/permission_repository.dart';

class FakePermissions implements PermissionRepository {
  FakePermissions([this.state = NotificationPermission.denied]);

  NotificationPermission state;

  /// What [requestNotification] leaves [state] as.
  NotificationPermission afterRequest = NotificationPermission.granted;
  var requests = 0;
  var mediaRequests = 0;
  MediaPermission afterMediaRequest = MediaPermission.granted;
  var settingsOpened = 0;

  @override
  Future<MediaPermission> requestMedia() async {
    mediaRequests++;
    return afterMediaRequest;
  }

  @override
  Future<NotificationPermission> notification() async => state;

  @override
  Future<NotificationPermission> requestNotification() async {
    requests++;
    return state = afterRequest;
  }

  @override
  Future<void> openAppSettings() async => settingsOpened++;
}
