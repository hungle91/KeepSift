import 'package:flutter_test/flutter_test.dart';

import '../../tool/check_arb.dart';

void main() {
  test('reports missing and extra keys', () {
    final report = checkArb({
      'en': {'a': 'A', '@a': {}, 'b': 'B'},
      'de': {'@@locale': 'de', 'a': 'A', 'c': 'C'},
    });
    expect(
      report.errors,
      unorderedEquals(['de: missing key "b"', 'de: extra key "c"']),
    );
  });

  Map<String, dynamic> typed(String message, String type) => {
    'k': message,
    '@k': {
      'placeholders': {
        'n': {'type': type},
      },
    },
  };

  List<String> errorsFor(String en, String locale, String translated) =>
      checkArb({
        'en': {'k': en},
        locale: {'k': translated},
      }).errors;

  test('reports placeholder name mismatch', () {
    expect(errorsFor('{count} of {size}', 'de', '{count} von {groesse}'), [
      'de: "k" is missing placeholder "size"',
      'de: "k" has unknown placeholder "groesse"',
    ]);
  });

  test('reports placeholder type mismatch', () {
    final report = checkArb({
      'en': typed('{n}', 'int'),
      'de': typed('{n}', 'String'),
    });
    expect(report.errors, ['de: "k" placeholder "n" is String, en has int']);
  });

  test('reports select turned into a plain placeholder', () {
    expect(errorsFor('{kind, select, a{A} other{B}}', 'vi', '{kind}'), [
      'vi: "k" placeholder "kind" must be a select, as in en',
    ]);
  });

  const enPlural = '{n, plural, one{{n} photo} other{{n} photos}}';

  test('requires the CLDR plural forms of each language', () {
    expect(errorsFor(enPlural, 'ru', '{n, plural, one{a} other{b}}'), [
      'ru: "k" plural "n" is missing: few, many',
    ]);
    expect(errorsFor(enPlural, 'ar', '{n, plural, other{b}}'), [
      'ar: "k" plural "n" is missing: zero, one, two, few, many',
    ]);
    expect(errorsFor(enPlural, 'vi', '{n, plural, other{{n} ảnh}}'), isEmpty);
    expect(errorsFor(enPlural, 'vi', '{n} ảnh'), isEmpty);
    expect(errorsFor(enPlural, 'de', '{n} Fotos'), [
      'de: "k" plural "n" is missing: one, other',
    ]);
  });

  test('checks plurals nested in other forms, and en itself', () {
    const nested = '{g, select, a{{n, plural, other{x}}} other{y}}';
    expect(
      checkArb({
        'en': {'k': nested},
      }).errors,
      ['en: "k" plural "n" is missing: one'],
    );
  });

  test('reports a language without a plural rule and broken syntax', () {
    expect(checkArb({'en': {}, 'sv': {}}).errors, [
      'sv: no plural rule for this language (SYSTEM_DESIGN §16.1)',
    ]);
    expect(errorsFor('A', 'de', '{n, plural, other{x}'), [
      'de: "k" has invalid ICU syntax',
    ]);
  });

  test('warns, without failing, when a text exceeds its declared limit', () {
    final report = checkArb({
      'en': {
        'k': 'Scan {n}',
        '@k': {'description': 'Button. Max 6 characters.'},
      },
      'de': {'k': 'Scannen {n}'},
    });
    expect(report.errors, isEmpty);
    expect(report.warnings, ['de: "k" is 8 characters, limit 6']);
  });

  test('measures the longest plural branch', () {
    final report = checkArb({
      'en': {
        'k': '{n, plural, one{abc} other{abcdefgh}}',
        '@k': {'description': 'Max 5 characters'},
      },
    });
    expect(report.warnings, ['en: "k" is 8 characters, limit 5']);
  });

  test('accepts what gen-l10n accepts', () {
    expect(errorsFor('{d}', 'de', '{d, date, ::yMd}'), isEmpty);
    expect(errorsFor(enPlural, 'de', '{n, plural, =1{a} other{b}}'), isEmpty);
    expect(
      checkArb({
        'en': {'k': '{n}'},
        'de': typed('{n}', 'num'),
      }).errors,
      isEmpty,
    );
  });

  test('rejects an unknown plural branch', () {
    expect(errorsFor('A', 'de', '{n, plural, otehr{c} other{b}}'), [
      'de: "k" has invalid ICU syntax',
    ]);
  });
}
