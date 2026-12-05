// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Analizar';

  @override
  String get reasonGroupExact => 'Idénticas byte a byte.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tomadas en $duration.',
      many: '$count de fotos tomadas en $duration.',
      one: '$count foto tomada en $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos similares.',
      many: '$count de fotos similares.',
      one: '$count foto similar.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La foto que se conserva es una favorita.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La foto que se conserva es el original en $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La foto que se conserva tiene la mayor resolución.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La foto que se conserva es la más nítida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La foto que se conserva es la más grande, $size.';
  }

  @override
  String get reasonKeepEarliest =>
      'La foto que se conserva es la copia más antigua.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segundos',
      many: '$count de segundos',
      one: '$count segundo',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutos',
      many: '$count de minutos',
      one: '$count minuto',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count horas',
      many: '$count de horas',
      one: '$count hora',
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
