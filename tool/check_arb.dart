// ARB check against app_en.arb (SYSTEM_DESIGN §16.7). Run from the repo root:
//   dart run tool/check_arb.dart
import 'dart:convert';
import 'dart:io';
import 'dart:math';

typedef ArbReport = ({List<String> errors, List<String> warnings});

const _other = ['other'];
const _oneOther = ['one', 'other'];
const _oneManyOther = ['one', 'many', 'other'];
const _slavic = ['one', 'few', 'many', 'other'];

// SYSTEM_DESIGN §16.1, CLDR column.
const pluralForms = {
  'vi': _other,
  'zh': _other,
  'ja': _other,
  'ko': _other,
  'id': _other,
  'th': _other,
  'ms': _other,
  'en': _oneOther,
  'de': _oneOther,
  'hi': _oneOther,
  'tr': _oneOther,
  'nl': _oneOther,
  'es': _oneManyOther,
  'fr': _oneManyOther,
  'pt': _oneManyOther,
  'it': _oneManyOther,
  'ru': _slavic,
  'pl': _slavic,
  'ar': ['zero', 'one', 'two', 'few', 'many', 'other'],
};

ArbReport checkArb(Map<String, Map<String, dynamic>> arbs) {
  final errors = <String>[];
  final warnings = <String>[];
  final en = arbs['en']!;
  final keys = en.keys.where((k) => !k.startsWith('@')).toList();
  final source = <String, IcuMessage?>{
    for (final key in keys) key: IcuMessage.parse(en[key] as String),
  };

  for (final MapEntry(key: locale, value: arb) in arbs.entries) {
    final forms = pluralForms[locale.split('_').first];
    if (forms == null) {
      errors.add(
        '$locale: no plural rule for this language (SYSTEM_DESIGN §16.1)',
      );
      continue;
    }
    for (final key in arb.keys) {
      if (!key.startsWith('@') && !source.containsKey(key)) {
        errors.add('$locale: extra key "$key"');
      }
    }
    for (final key in keys) {
      final at = '$locale: "$key"';
      final text = arb[key];
      if (text == null) {
        errors.add('$locale: missing key "$key"');
        continue;
      }
      final message = IcuMessage.parse(text as String);
      if (message == null) {
        errors.add('$at has invalid ICU syntax');
        continue;
      }

      final limit = RegExp(r'Max (\d+) characters')
          .firstMatch('${en['@$key']?['description']}');
      if (limit != null && message.length > int.parse(limit[1]!)) {
        warnings.add('$at is ${message.length} characters, limit ${limit[1]}');
      }

      for (final (:name, start: _, end: _, :branches) in message.plurals) {
        final missing = forms.where((f) => !branches.containsKey(f));
        if (missing.isNotEmpty) {
          errors.add('$at plural "$name" is missing: ${missing.join(', ')}');
        }
      }

      final original = source[key];
      if (original == null) continue;
      for (final name in original.args.difference(message.args)) {
        errors.add('$at is missing placeholder "$name"');
      }
      for (final name in message.args.difference(original.args)) {
        errors.add('$at has unknown placeholder "$name"');
      }
      for (final name in original.selects.difference(message.selects)) {
        errors.add('$at placeholder "$name" must be a select, as in en');
      }
      for (final name in message.selects.difference(original.selects)) {
        errors.add('$at placeholder "$name" is a select, but not in en');
      }
      // A translation that drops the plural syntax skips the loop above.
      final plain = {for (final p in original.plurals) p.name}
          .difference({for (final p in message.plurals) p.name})
          .intersection(message.args);
      if (forms.length > 1) {
        for (final name in plain) {
          errors.add('$at plural "$name" is missing: ${forms.join(', ')}');
        }
      }

      final types = arb['@$key']?['placeholders'] as Map? ?? {};
      final enTypes = en['@$key']?['placeholders'] as Map? ?? {};
      for (final name in types.keys) {
        final type = types[name]?['type'];
        final expected = enTypes[name]?['type'];
        if (type != null && expected != null && type != expected) {
          errors.add('$at placeholder "$name" is $type, en has $expected');
        }
      }
    }
  }
  return (errors: errors, warnings: warnings);
}

/// Offsets: [start, end) spans the whole block, a branch only its body.
typedef IcuPlural = ({
  String name,
  int start,
  int end,
  Map<String, (int, int)> branches,
});

/// The subset of ICU MessageFormat that gen-l10n accepts without escaping.
class IcuMessage {
  final args = <String>{};

  /// Offsets of the code units that are text to translate.
  final literals = <int>{};
  final selects = <String>{};
  final plurals = <IcuPlural>[];

  /// True when a placeholder is formatted as a date or time.
  bool formats = false;

  /// Longest branch, placeholders not counted.
  // shortcut: counts code points, so Thai or Hindi marks inflate it; count
  // graphemes if the warnings get noisy.
  int length = 0;

  static final _open = RegExp(r'\{\s*(\w+)\s*');
  static final _kind = RegExp(r',\s*(plural|select)\s*,\s*');
  static final _format = RegExp(r',\s*(date|time)\s*,[^{}]*');
  static final _branch = RegExp(r'\s*(=?\w+)\s*\{');

  // gen-l10n reads =0, =1 and =2 as these categories.
  static const _exact = {'=0': 'zero', '=1': 'one', '=2': 'two'};
  static const _categories = {'zero', 'one', 'two', 'few', 'many', 'other'};

  static IcuMessage? parse(String source) {
    final message = IcuMessage();
    final end = message._text(source, 0);
    if (end == null || end.$1 != source.length) return null;
    message.length = end.$2;
    return message;
  }

  /// Reads up to an unmatched `}` or the end; returns (position, length).
  (int, int)? _text(String s, int i) {
    var length = 0;
    while (i < s.length && s[i] != '}') {
      if (s[i] != '{') {
        literals.add(i);
        final rune = s.codeUnitAt(i);
        if (rune < 0xDC00 || rune > 0xDFFF) length++;
        i++;
        continue;
      }
      final open = _open.matchAsPrefix(s, i);
      if (open == null) return null;
      final name = open[1]!;
      args.add(name);
      final start = open.start;
      final format = _format.matchAsPrefix(s, open.end);
      if (format != null) formats = true;
      i = format?.end ?? open.end;
      final kind = _kind.matchAsPrefix(s, i);
      final branches = <String, (int, int)>{};
      if (kind != null) {
        i = kind.end;
        var longest = 0;
        for (var b = _branch.matchAsPrefix(s, i); b != null;) {
          final body = _text(s, b.end);
          if (body == null || body.$1 >= s.length) return null;
          if (kind[1] == 'select') {
            branches[b[1]!] = (b.end, body.$1);
          } else {
            final category = _exact[b[1]] ?? b[1]!;
            if (!_categories.contains(category)) return null;
            branches[category] = (b.end, body.$1);
          }
          longest = max(longest, body.$2);
          i = body.$1 + 1;
          b = _branch.matchAsPrefix(s, i);
        }
        if (!branches.containsKey('other') && kind[1] == 'select') return null;
        length += longest;
        i += s.substring(i).length - s.substring(i).trimLeft().length;
      }
      if (i >= s.length || s[i] != '}') return null;
      i++;
      if (kind?[1] == 'select') selects.add(name);
      if (kind?[1] == 'plural') {
        plurals.add((name: name, start: start, end: i, branches: branches));
      }
    }
    return (i, length);
  }
}

Map<String, Map<String, dynamic>> readArbs() => {
  // app_en_XA.arb is the generated pseudo-locale, not a language.
  for (final file in Directory('lib/l10n').listSync().whereType<File>())
    if (RegExp(r'app_(?!en_XA)(\w+)\.arb$').firstMatch(file.path)
        case final match?)
      match[1]!: jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
};

void main() {
  final arbs = readArbs();
  final report = checkArb(arbs);
  // `::warning::` and `::error::` become annotations in GitHub Actions.
  for (final warning in report.warnings) {
    stdout.writeln('::warning::$warning');
  }
  for (final error in report.errors) {
    stdout.writeln('::error::$error');
  }
  stdout.writeln(
    '${arbs.length} ARB files: ${report.errors.length} errors, '
    '${report.warnings.length} warnings',
  );
  if (report.errors.isNotEmpty) exitCode = 1;
}
