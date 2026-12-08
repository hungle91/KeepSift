import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';

import '../support/fake_permissions.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakePermissions permissions;
  late MediaPermissionViewModel model;

  setUp(() {
    permissions = FakePermissions();
    model = MediaPermissionViewModel(permissions);
  });

  tearDown(() => model.dispose());

  test('unknown until read', () async {
    expect(model.state, isNull);

    permissions.mediaState = MediaPermission.limited;
    await model.refresh();

    expect(model.state, MediaPermission.limited);
  });

  for (final state in [
    MediaPermission.denied,
    MediaPermission.limited,
    MediaPermission.granted,
  ]) {
    test('grant from $state asks the system', () async {
      permissions.mediaState = state;
      await model.refresh();

      await model.grant();

      expect(permissions.mediaRequests, 1);
      expect(permissions.settingsOpened, 0);
      expect(model.state, MediaPermission.granted);
    });
  }

  test('grant when permanently denied opens app settings', () async {
    permissions.mediaState = MediaPermission.permanentlyDenied;
    await model.refresh();

    await model.grant();

    expect(permissions.mediaRequests, 0);
    expect(permissions.settingsOpened, 1);
  });

  test('grant when limited to the picker opens app settings', () async {
    permissions.mediaState = MediaPermission.limited;
    permissions.pickerOnly = true;

    await model.grant();

    expect(permissions.mediaRequests, 0);
    expect(permissions.settingsOpened, 1);
  });

  test('grant before the first read asks the system', () async {
    await model.grant();

    expect(permissions.mediaRequests, 1);
  });

  test('grant reads the state first, so a stale one cannot misroute', () async {
    permissions.mediaState = MediaPermission.denied;
    await model.refresh();
    permissions.mediaState = MediaPermission.permanentlyDenied;

    await model.grant();

    expect(permissions.mediaRequests, 0);
    expect(permissions.settingsOpened, 1);
  });

  test('coming back to the app reads the state again', () async {
    permissions.mediaState = MediaPermission.denied;
    await model.refresh();
    var notified = 0;
    model.addListener(() => notified++);

    permissions.mediaState = MediaPermission.granted;
    final binding = TestWidgetsFlutterBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();

    expect(model.state, MediaPermission.granted);
    expect(notified, 1);
  });

  test('a failed read keeps the last state', () async {
    permissions.mediaState = MediaPermission.limited;
    await model.refresh();

    permissions.failReads = true;
    await model.refresh();
    await model.grant();

    expect(model.state, MediaPermission.limited);
  });

  test('a failed first read is denied, so the screen is not stuck', () async {
    permissions.failReads = true;
    await model.refresh();

    expect(model.state, MediaPermission.denied);
  });
}
