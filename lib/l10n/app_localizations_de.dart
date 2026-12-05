// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scannen';

  @override
  String get reasonGroupExact => 'Byte für Byte identisch.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos innerhalb von $duration aufgenommen.',
      one: '$count Foto innerhalb von $duration aufgenommen.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ähnliche Fotos.',
      one: '$count ähnliches Foto.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Das behaltene Foto ist ein Favorit.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Das behaltene Foto ist das Original in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Das behaltene Foto hat die höchste Auflösung.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Das behaltene Foto ist am schärfsten, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Das behaltene Foto ist am größten, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Das behaltene Foto ist die älteste Kopie.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '$count Sekunde',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '$count Minute',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Stunden',
      one: '$count Stunde',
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
