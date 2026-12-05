// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Analisar';

  @override
  String get reasonGroupExact => 'Idênticas byte a byte.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tiradas em $duration.',
      many: '$count de fotos tiradas em $duration.',
      one: '$count foto tirada em $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos semelhantes.',
      many: '$count de fotos semelhantes.',
      one: '$count foto semelhante.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'A foto mantida é uma favorita.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'A foto mantida é o original em $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'A foto mantida tem a maior resolução.';

  @override
  String reasonKeepSharpest(String size) {
    return 'A foto mantida é a mais nítida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'A foto mantida é a maior, $size.';
  }

  @override
  String get reasonKeepEarliest => 'A foto mantida é a cópia mais antiga.';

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
