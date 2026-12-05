// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Skanuj';

  @override
  String get reasonGroupExact => 'Identyczne co do bajta.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdjęcia zrobione w ciągu $duration.',
      many: '$count zdjęć zrobionych w ciągu $duration.',
      few: '$count zdjęcia zrobione w ciągu $duration.',
      one: '$count zdjęcie zrobione w ciągu $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podobnego zdjęcia.',
      many: '$count podobnych zdjęć.',
      few: '$count podobne zdjęcia.',
      one: '$count podobne zdjęcie.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Zachowane zdjęcie jest ulubione.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Zachowane zdjęcie to oryginał w $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Zachowane zdjęcie ma najwyższą rozdzielczość.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Zachowane zdjęcie jest najostrzejsze, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Zachowane zdjęcie jest największe, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Zachowane zdjęcie to najstarsza kopia.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekund',
      one: '$count sekundy',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minut',
      one: '$count minuty',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godziny',
      many: '$count godzin',
      few: '$count godzin',
      one: '$count godziny',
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
