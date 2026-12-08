import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/logic/app_languages.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('reads language, script and region from a tag', () {
    expect(localeFromTag('en'), const Locale('en'));
    expect(localeFromTag('fr-CA'), const Locale('fr', 'CA'));
    expect(
      localeFromTag('zh-Hant-TW'),
      const Locale.fromSubtags(
        languageCode: 'zh',
        scriptCode: 'Hant',
        countryCode: 'TW',
      ),
    );
    expect(
      localeFromTag('zh-Hans'),
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
    );
    expect(localeFromTag('es-419'), const Locale('es', '419'));
    expect(localeFromTag('de-DE-u-nu-latn'), const Locale('de', 'DE'));
  });

  test('every row shows its own translation', () {
    expect(appLanguages, hasLength(20));
    for (final language in appLanguages) {
      expect(languageOf(language.tag), same(language), reason: language.tag);
    }
  });

  test('a regional or unknown tag picks the row it shows', () {
    String name(String tag) => languageOf(tag).name;
    expect(name('fr-CA'), 'Français');
    expect(name('pt-BR'), 'Português');
    expect(name('zh-CN'), '简体中文');
    expect(name('zh-Hant-HK'), '繁體中文');
    expect(name('zh-HK'), '繁體中文');
    expect(name('zh-MO'), '繁體中文');
    expect(name('id-ID'), 'Bahasa Indonesia');
    expect(name('sw'), 'English');
  });
}
