// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Tara';

  @override
  String get reasonGroupExact => 'Bayt bayt aynı.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf $duration içinde çekildi.',
      one: '$count fotoğraf $duration içinde çekildi.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count benzer fotoğraf.',
      one: '$count benzer fotoğraf.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Saklanan fotoğraf favorilerde.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Saklanan fotoğraf $bucket içindeki orijinal.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Saklanan fotoğrafın çözünürlüğü en yüksek.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Saklanan fotoğraf en net olanı, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Saklanan fotoğraf en büyüğü, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Saklanan fotoğraf en eski kopya.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saniye',
      one: '$count saniye',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika',
      one: '$count dakika',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat',
      one: '$count saat',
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
