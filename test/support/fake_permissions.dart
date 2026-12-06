import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/permission_repository.dart';

class FakePermissions implements PermissionRepository {
  FakePermissions([this.state = NotificationPermission.denied]);

  NotificationPermission state;

  /// What [requestNotification] leaves [state] as.
  NotificationPermission afterRequest = NotificationPermission.granted;
  var requests = 0;
  var settingsOpened = 0;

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
