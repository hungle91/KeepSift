import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/privacy_policy.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:keepsift/logic/settings_view_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingSettings extends SettingsRepository {
  _FailingSettings(super.prefs, {this.returnsFalse = false});

  final bool returnsFalse;

  @override
  Future<bool> setAnalyticsEnabled(bool value) =>
      returnsFalse ? Future.value(false) : Future.error(Exception('disk full'));
}

late SharedPreferences prefs;
var online = true;
final opened = <Uri>[];

var openFails = false;

SettingsViewModel build([SettingsRepository? repository]) => SettingsViewModel(
  repository ?? SettingsRepository(prefs),
  isOnline: () async => online,
  openUrl: (uri) async {
    if (openFails) throw Exception('no browser');
    opened.add(uri);
  },
);

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    online = true;
    openFails = false;
    opened.clear();
  });

  test('analytics starts from the stored value, off by default', () async {
    expect(build().analytics, isFalse);
    await prefs.setBool('analytics_enabled', true);
    expect(build().analytics, isTrue);
  });

  test('a changed switch is saved', () async {
    final model = build();
    await model.setAnalytics(true);

    expect(model.analytics, isTrue);
    expect(prefs.getBool('analytics_enabled'), isTrue);
  });

  test('a failed save puts the switch back to the saved value', () async {
    final model = build(_FailingSettings(prefs));
    final values = <bool>[];
    model.addListener(() => values.add(model.analytics));
    await model.setAnalytics(true);

    expect(model.analytics, isFalse);
    expect(values, [true, false]);
  });

  test('a save that reports false puts the switch back too', () async {
    final model = build(_FailingSettings(prefs, returnsFalse: true));
    await model.setAnalytics(true);

    expect(model.analytics, isFalse);
  });

  test('the policy opens when online', () async {
    final model = build();
    await model.openPolicy();

    expect(opened, [Uri.parse(privacyPolicyUrl)]);
    expect(model.policyOffline, isFalse);
  });

  test('a phone with no browser leaves the page as it was', () async {
    openFails = true;
    final model = build();
    await model.openPolicy();

    expect(model.policyOffline, isFalse);
  });

  test('offline opens nothing and shows the banner', () async {
    online = false;
    final model = build();
    await model.openPolicy();

    expect(opened, isEmpty);
    expect(model.policyOffline, isTrue);
  });

  test('retry with a network opens the policy and clears the banner', () async {
    online = false;
    final model = build();
    await model.openPolicy();
    online = true;
    await model.openPolicy();

    expect(opened, hasLength(1));
    expect(model.policyOffline, isFalse);
  });

  test(
    'coming back with a network clears the banner without opening',
    () async {
      online = false;
      final model = build();
      await model.openPolicy();
      online = true;
      await model.recheck();

      expect(model.policyOffline, isFalse);
      expect(opened, isEmpty);
    },
  );

  test('recheck does nothing while no banner shows', () async {
    online = false;
    final model = build();
    await model.recheck();

    expect(model.policyOffline, isFalse);
  });
}
