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
}
