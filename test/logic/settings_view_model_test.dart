import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/data/settings_repository.dart';
import 'package:keepsift/data/support.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/settings_view_model.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingSettings extends SettingsRepository {
  _FailingSettings(super.prefs, {this.returnsFalse = false});

  final bool returnsFalse;

  @override
  Future<bool> setSimilarThreshold(int value) =>
      returnsFalse ? Future.value(false) : Future.error(Exception('disk full'));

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
  appVersion: () async => '1.2.0 (7)',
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

  group('similar sensitivity', () {
    test(
      'starts at the calibrated T, and keeps a saved value in range',
      () async {
        expect(build().similarThreshold, 6);
        await prefs.setInt('similar_threshold', 4);
        expect(build().similarThreshold, 4);
        await prefs.setInt('similar_threshold', 9);
        expect(build().similarThreshold, 6);
        await prefs.setInt('similar_threshold', 1);
        expect(build().similarThreshold, 4);
      },
    );

    test('a changed value is saved', () async {
      final model = build();
      await model.setSimilarThreshold(5);

      expect(model.similarThreshold, 5);
      expect(prefs.getInt('similar_threshold'), 5);
    });

    test('a failed save puts the saved value back', () async {
      final model = build(_FailingSettings(prefs));
      await model.setSimilarThreshold(4);
      expect(model.similarThreshold, 6);

      final reported = build(_FailingSettings(prefs, returnsFalse: true));
      await reported.setSimilarThreshold(4);
      expect(reported.similarThreshold, 6);
    });
  });

  group('collection follows the switch', () {
    final applied = <bool>[];
    SettingsViewModel withConsent([SettingsRepository? repository]) =>
        SettingsViewModel(
          repository ?? SettingsRepository(prefs),
          applyConsent: (enabled) async => applied.add(enabled),
        );

    setUp(applied.clear);

    test('nothing is applied before the user touches the switch', () {
      withConsent();
      expect(applied, isEmpty);
    });

    test('on and off take effect at once', () async {
      final model = withConsent();
      await model.setAnalytics(true);
      await model.setAnalytics(false);

      expect(applied, [true, false]);
    });

    test('a failed save keeps collection at the saved value', () async {
      final model = withConsent(_FailingSettings(prefs));
      await model.setAnalytics(true);

      expect(applied, [false]);
    });

    test('a failing client does not break the switch', () async {
      final model = SettingsViewModel(
        SettingsRepository(prefs),
        applyConsent: (_) => Future.error(Exception('no firebase')),
      );
      await model.setAnalytics(true);

      expect(model.analytics, isTrue);
    });
  });

  test('the policy opens when online, in the language shown', () async {
    final model = build();
    await model.openPolicy('zh_Hant_TW');

    expect(opened, [
      Uri.parse('https://keepsift.xocami.com/privacy/?lang=zh_Hant_TW'),
    ]);
    expect(model.offline, isNull);
  });

  test('a phone with no browser leaves the page as it was', () async {
    openFails = true;
    final model = build();
    await model.openPolicy('en');

    expect(model.offline, isNull);
  });

  test('offline opens nothing and shows the banner', () async {
    online = false;
    final model = build();
    await model.openPolicy('en');

    expect(opened, isEmpty);
    expect(model.offline, OfflineLink.policy);
  });

  test('retry with a network opens the policy and clears the banner', () async {
    online = false;
    final model = build();
    await model.openPolicy('en');
    online = true;
    await model.openPolicy('en');

    expect(opened, hasLength(1));
    expect(model.offline, isNull);
  });

  test(
    'coming back with a network clears the banner without opening',
    () async {
      online = false;
      final model = build();
      await model.openPolicy('en');
      online = true;
      await model.recheck();

      expect(model.offline, isNull);
      expect(opened, isEmpty);
    },
  );

  test('recheck does nothing while no banner shows', () async {
    online = false;
    final model = build();
    await model.recheck();

    expect(model.offline, isNull);
  });

  test(
    'the translation report opens an email with language and version',
    () async {
      final l10n = lookupAppLocalizations(const Locale('vi'));
      await build().reportTranslation(l10n);

      final uri = opened.single;
      expect(uri.scheme, 'mailto');
      expect(uri.path, supportEmail);
      final query = Uri.splitQueryString(uri.query);
      expect(query['subject'], l10n.translationReportSubject);
      expect(query['body'], l10n.translationReportBody('vi', '1.2.0 (7)'));
      expect(uri.query, isNot(contains('+')), reason: 'mail apps show + as is');
    },
  );

  test('the translation report names the exact translation shown', () async {
    await build().reportTranslation(
      lookupAppLocalizations(
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
          countryCode: 'TW',
        ),
      ),
    );

    expect(
      Uri.splitQueryString(opened.single.query)['body'],
      contains('zh_Hant_TW'),
    );
  });

  test('no email app or no version still leaves the page as it was', () async {
    openFails = true;
    await expectLater(
      build().reportTranslation(lookupAppLocalizations(const Locale('en'))),
      completes,
    );
    expect(opened, isEmpty);

    final model = SettingsViewModel(
      SettingsRepository(prefs),
      openUrl: (uri) async => opened.add(uri),
      appVersion: () => Future.error(Exception('no bridge')),
    );
    await model.reportTranslation(lookupAppLocalizations(const Locale('en')));

    expect(
      Uri.splitQueryString(opened.single.query)['body'],
      contains('App version: ?'),
    );
  });
}
