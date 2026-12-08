import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/format_size.dart';

const nbsp = ' ';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));

  test('uses base 1000 and one decimal at most', () {
    expect(formatSize(en, 0), '0${nbsp}B');
    expect(formatSize(en, 999), '999${nbsp}B');
    expect(formatSize(en, 1000), '1${nbsp}kB');
    expect(formatSize(en, 4100000), '4.1${nbsp}MB');
    expect(formatSize(en, 1540000000), '1.5${nbsp}GB');
    expect(formatSize(en, 2000000000000), '2,000${nbsp}GB');
  });

  test('moves to the next unit when rounding reaches 1000', () {
    expect(formatSize(en, 999949), '999.9${nbsp}kB');
    expect(formatSize(en, 999950), '1${nbsp}MB');
  });

  test('formats the number and unit for the locale', () {
    expect(
      formatSize(lookupAppLocalizations(const Locale('vi')), 4100000),
      '4,1${nbsp}MB',
    );
    expect(
      formatSize(lookupAppLocalizations(const Locale('fr')), 4100000),
      '4,1${nbsp}Mo',
    );
  });

  test('formats en, de, ar, hi, ru and pl at the unit boundaries', () {
    const sizes = [
      0,
      999,
      1000,
      4100000,
      999999999,
      1000000000,
      123456700000000,
    ];
    // Hindi groups digits as lakh and crore.
    const expected = {
      'en': ['0 B', '999 B', '1 kB', '4.1 MB', '1 GB', '1 GB', '123,456.7 GB'],
      'de': ['0 B', '999 B', '1 kB', '4,1 MB', '1 GB', '1 GB', '123.456,7 GB'],
      'ar': [
        '0 ب',
        '999 ب',
        '1 ك.ب',
        '4.1 م.ب',
        '1 غ.ب',
        '1 غ.ب',
        '123,456.7 غ.ب',
      ],
      'hi': ['0 B', '999 B', '1 kB', '4.1 MB', '1 GB', '1 GB', '1,23,456.7 GB'],
      // Russian and Polish group digits with a no-break space too.
      'ru': [
        '0 Б',
        '999 Б',
        '1 кБ',
        '4,1 МБ',
        '1 ГБ',
        '1 ГБ',
        '123${nbsp}456,7 ГБ',
      ],
      'pl': [
        '0 B',
        '999 B',
        '1 kB',
        '4,1 MB',
        '1 GB',
        '1 GB',
        '123${nbsp}456,7 GB',
      ],
    };
    for (final MapEntry(key: locale, value: texts) in expected.entries) {
      final l10n = lookupAppLocalizations(Locale(locale));
      expect(
        [for (final size in sizes) formatSize(l10n, size)],
        [for (final text in texts) text.replaceFirst(' ', nbsp)],
        reason: locale,
      );
    }
  });
}
