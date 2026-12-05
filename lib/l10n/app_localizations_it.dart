// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scansiona';

  @override
  String get reasonGroupExact => 'Identiche byte per byte.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto scattate in $duration.',
      many: '$count di foto scattate in $duration.',
      one: '$count foto scattata in $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto simili.',
      many: '$count di foto simili.',
      one: '$count foto simile.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La foto mantenuta è tra i preferiti.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La foto mantenuta è l\'originale in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La foto mantenuta ha la risoluzione più alta.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La foto mantenuta è la più nitida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La foto mantenuta è la più grande, $size.';
  }

  @override
  String get reasonKeepEarliest => 'La foto mantenuta è la copia più vecchia.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi',
      many: '$count di secondi',
      one: '$count secondo',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti',
      many: '$count di minuti',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore',
      many: '$count di ore',
      one: '$count ora',
    );
    return '$_temp0';
  }

  @override
  String sizeBytes(String value) {
    return '$value B';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value kB';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value MB';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value GB';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '$group $keeper';
  }
}
