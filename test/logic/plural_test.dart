import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/l10n/app_localizations.dart';

/// SYSTEM_DESIGN §16.8: the plural category CLDR gives each boundary count.
const _counts = [0, 1, 2, 5, 11, 21, 100];
const _categories = {
  'ru': ['many', 'one', 'few', 'many', 'many', 'one', 'many'],
  'pl': ['many', 'one', 'few', 'many', 'many', 'many', 'many'],
  'ar': ['zero', 'one', 'two', 'few', 'many', 'many', 'other'],
};

/// Messages that are one plural and nothing else, each with a count only.
final _messages = <String, String Function(AppLocalizations, int)>{
  'groupScreenPhotos': (l, n) => l.groupScreenPhotos(n),
  'resultsSkipped': (l, n) => l.resultsSkipped(n),
  'resultsScanned': (l, n) => l.resultsScanned(n),
  'thumbMoreLabel': (l, n) => l.thumbMoreLabel(n),
  'resultsGroups': (l, n) => l.resultsGroups(n),
  'cleanupRetryButton': (l, n) => l.cleanupRetryButton(n),
  'whatIfCleanButton': (l, n) => l.whatIfCleanButton(n),
  'cleanupTrashedTitle': (l, n) => l.cleanupTrashedTitle(n),
  'cleanupDeletedTitle': (l, n) => l.cleanupDeletedTitle(n),
  'cleanupRestored': (l, n) => l.cleanupRestored(n),
};

/// The branches of `{count, plural, one{..} other{..}}`, braces nested.
Map<String, String> _branches(String icu) {
  final head = RegExp(r'^\{count, plural,\s*').firstMatch(icu)!;
  final branches = <String, String>{};
  var i = head.end;
  while (icu[i] != '}') {
    final open = icu.indexOf('{', i);
    final name = icu.substring(i, open).trim();
    var depth = 1;
    var j = open + 1;
    while (depth > 0) {
      depth += switch (icu[j]) {
        '{' => 1,
        '}' => -1,
        _ => 0,
      };
      j++;
    }
    branches[name] = icu.substring(open + 1, j - 1);
    i = j;
    while (icu[i] == ' ') {
      i++;
    }
  }
  expect(i, icu.length - 1, reason: 'nothing follows the plural: $icu');
  return branches;
}

void main() {
  for (final MapEntry(key: language, value: categories)
      in _categories.entries) {
    group(language, () {
      final l10n = lookupAppLocalizations(Locale(language));
      final arb = jsonDecode(
        File('lib/l10n/app_$language.arb').readAsStringSync(),
      ) as Map<String, dynamic>;

      for (final MapEntry(key: key, value: message) in _messages.entries) {
        test('$key has every form CLDR uses and picks the right one', () {
          final branches = _branches(arb[key] as String);
          expect(branches.keys.toSet(), {...categories, 'other'});

          for (var i = 0; i < _counts.length; i++) {
            final n = _counts[i];
            expect(
              message(l10n, n),
              branches[categories[i]]!.replaceAll('{count}', '$n'),
              reason: '$key at $n should use ${categories[i]}',
            );
          }
        });
      }
    });
  }
}
