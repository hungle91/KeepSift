// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Analyser';

  @override
  String get reasonGroupExact => 'Identiques octet par octet.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos prises en $duration.',
      many: '$count de photos prises en $duration.',
      one: '$count photo prise en $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos similaires.',
      many: '$count de photos similaires.',
      one: '$count photo similaire.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La photo conservée est un favori.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La photo conservée est l\'original dans $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La photo conservée a la meilleure résolution.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La photo conservée est la plus nette, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La photo conservée est la plus lourde, $size.';
  }

  @override
  String get reasonKeepEarliest =>
      'La photo conservée est la copie la plus ancienne.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      many: '$count de secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      many: '$count de minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count heures',
      many: '$count d\'heures',
      one: '$count heure',
    );
    return '$_temp0';
  }

  @override
  String sizeBytes(String value) {
    return '$value o';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value ko';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value Mo';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value Go';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '$group $keeper';
  }
}
