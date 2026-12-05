import 'package:flutter_test/flutter_test.dart';

import '../../tool/gen_native_strings.dart';

void main() {
  Map<String, dynamic> native(String message, [Map<String, String>? types]) => {
    'k': message,
    '@k': {
      'x-native': true,
      if (types != null)
        'placeholders': {
          for (final MapEntry(:key, :value) in types.entries)
            key: {'type': value},
        },
    },
  };

  String body(String xml) => RegExp(
    r'<resources>\n(.*)</resources>',
    dotAll: true,
  ).firstMatch(xml)![1]!.trim();

  String english(String message, [Map<String, String>? types]) =>
      body(nativeStrings({'en': native(message, types)})['values']!);

  test('exports only the keys marked in en', () {
    final files = nativeStrings({
      'en': {...native('A'), 'ui': 'B'},
      'de': {'k': 'C', 'ui': 'D'},
    });
    expect(body(files['values']!), '<string name="k">A</string>');
    expect(body(files['values-de']!), '<string name="k">C</string>');
  });

  test('uses the Android folder names and leaves out the pseudo-locale', () {
    final files = nativeStrings({
      for (final locale in ['en', 'en_XA', 'id', 'zh', 'zh_Hant_TW', 'pt'])
        locale: native('A'),
    });
    expect(files.keys, [
      'values',
      'values-in',
      'values-b+zh+Hans',
      'values-b+zh+Hant+TW',
      'values-pt',
    ]);
  });

  test('numbers placeholders in en order, %d for int', () {
    final files = nativeStrings({
      'en': native('{count} files, {size}, 100%', {
        'count': 'int',
        'size': 'String',
      }),
      'ja': {'k': '{size}・{count}件'},
    });
    expect(
      body(files['values']!),
      r'<string name="k">%1$d files, %2$s, 100%%</string>',
    );
    expect(body(files['values-ja']!), r'<string name="k">%2$s・%1$d件</string>');
  });

  test('turns a plural into <plurals> with the surrounding text', () {
    final files = nativeStrings({
      'en': native('Freed {n, plural, one{{n} file} other{{n} files}}!', {
        'n': 'int',
      }),
      'vi': {'k': 'Đã dọn {n} mục'},
    });
    expect(
      body(files['values']!),
      '<plurals name="k">\n'
      '        <item quantity="one">Freed %1\$d file!</item>\n'
      '        <item quantity="other">Freed %1\$d files!</item>\n'
      '    </plurals>',
    );
    expect(
      body(files['values-vi']!),
      '<plurals name="k">\n'
      '        <item quantity="other">Đã dọn %1\$d mục</item>\n'
      '    </plurals>',
    );
  });

  test('escapes what Android and XML would change', () {
    expect(
      english('It\'s "A" & <B> \\ C\nD'),
      r'''<string name="k">It\'s \"A\" &amp; &lt;B&gt; \\ C\nD</string>''',
    );
    expect(english('a\tb\r'), r'<string name="k">a\tb</string>');
    expect(english('@me'), r'<string name="k">\@me</string>');
    expect(english(' a  b '), '<string name="k">" a  b "</string>');
    expect(english('@a  b'), '<string name="k">"@a  b"</string>');
    expect(english('5% %'), '<string name="k" formatted="false">5% %</string>');
  });

  test('refuses what Android cannot express', () {
    for (final message in [
      '{a, select, x{y} other{z}}',
      '{d, date, ::yMd}',
      '{a, plural, other{x}} {b, plural, other{y}}',
      // English has no "zero" quantity on Android.
      '{n, plural, zero{none} one{x} other{y}}',
      // =1 means exactly 1, Android's "one" also covers 21 in some languages.
      '{n, plural, =1{x} other{y}}',
      '{n, plural, one{x}}',
    ]) {
      expect(() => english(message), throwsFormatException, reason: message);
    }
  });
}
