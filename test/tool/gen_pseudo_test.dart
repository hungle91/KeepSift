import 'package:flutter_test/flutter_test.dart';

import '../../tool/gen_pseudo.dart';

void main() {
  String pseudo(String message) =>
      pseudoArb({'k': message, '@k': {}})['k'] as String;

  test('accents letters and brackets the text', () {
    expect(pseudo('Scan'), '[Šçåñ]');
  });

  test('pads long text by 30 to 40 percent', () {
    const text = 'Move to trash and free up space now please';
    expect(pseudo(text).length / text.length, inInclusiveRange(1.3, 1.4));
  });

  test('never pads a seven letter text by less than 30 percent', () {
    expect(pseudo('Storage').length, 10);
  });

  test('names the key whose ICU syntax is broken', () {
    expect(
      () => pseudoArb({'hello': 'Hi {name'}),
      throwsA(predicate((e) => '$e'.contains('"hello"'))),
    );
  });

  test('keeps placeholders and ICU syntax', () {
    expect(
      pseudo('{n, plural, =1{a {size}} other{{n} b}}'),
      startsWith('[{n, plural, =1{å {size}} other{{n} ƀ}}'),
    );
    expect(
      pseudo('{d, date, ::yMd} {k, select, a{c} other{e}}'),
      startsWith('[{d, date, ::yMd} {k, select, a{ç} other{é}}'),
    );
  });

  test('drops metadata and names the locale', () {
    expect(pseudoArb({'@@locale': 'en', 'k': 'a', '@k': {}}).keys, [
      '@@locale',
      'k',
    ]);
  });
}
