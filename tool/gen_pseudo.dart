// Writes the debug pseudo-locale (SYSTEM_DESIGN §16.8). Run from the repo root
// before gen-l10n:
//   dart run tool/gen_pseudo.dart
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'check_arb.dart';

const _plain = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
const _accented = 'åƀçðéƒĝĥîĵķļɱñöþɋŕšţûṽŵẋýžÅƁÇÐÉƑĜĤÎĴĶĻṀÑÖÞɊŔŠŢÛṼŴẊÝŽ';

Map<String, dynamic> pseudoArb(Map<String, dynamic> en) => {
  '@@locale': 'en_XA',
  for (final MapEntry(:key, :value) in en.entries)
    if (!key.startsWith('@')) key: _pseudo(key, value as String),
};

String _pseudo(String key, String source) {
  final message =
      IcuMessage.parse(source) ??
      (throw FormatException('"$key" has invalid ICU syntax', source));
  final text = [
    for (var i = 0; i < source.length; i++)
      if (message.literals.contains(i) && _plain.contains(source[i]))
        _accented[_plain.indexOf(source[i])]
      else
        source[i],
  ].join();
  // 35% longer, the two brackets included.
  final padding = '~' * max(0, (message.length * 0.35).ceil() - 2);
  return '[$text$padding]';
}

void main() {
  final en = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync());
  File('lib/l10n/app_en_XA.arb').writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(pseudoArb(en))}\n',
  );
}
