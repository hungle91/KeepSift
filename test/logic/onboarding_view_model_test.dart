import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:keepsift/logic/media_permission_view_model.dart';
import 'package:keepsift/logic/onboarding_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_permissions.dart';

enum _Failure { none, throws, returnsFalse }

class _FlakySettings extends SettingsRepository {
  _FlakySettings(super.prefs);

  var failure = _Failure.none;

  @override
  Future<bool> setAnalyticsEnabled(bool value) async {
    switch (failure) {
      case _Failure.throws:
        throw StateError('disk');
      case _Failure.returnsFalse:
        return false;
      case _Failure.none:
        return super.setAnalyticsEnabled(value);
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FlakySettings settings;
  late MediaPermissionViewModel access;
  late OnboardingViewModel model;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = _FlakySettings(await SharedPreferences.getInstance());
    access = MediaPermissionViewModel(FakePermissions());
    model = OnboardingViewModel(settings, access);
  });

  tearDown(() => access.dispose());

  test('a saved switch keeps its value', () async {
    await model.setAnalytics(true);

    expect(model.analytics, isTrue);
    expect(settings.analyticsEnabled, isTrue);
  });

  for (final failure in [_Failure.throws, _Failure.returnsFalse]) {
    test(
      'a failed write ($failure) returns the switch to the saved value',
      () async {
        settings.failure = failure;
        var notified = 0;
        model.addListener(() => notified++);

        await model.setAnalytics(true);

        expect(model.analytics, isFalse);
        expect(settings.analyticsEnabled, isFalse);
        expect(notified, 2);
      },
    );
  }
}
