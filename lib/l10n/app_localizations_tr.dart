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
  String get navHome => 'Ana sayfa';

  @override
  String get navTrash => 'Çöp kutusu';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get reasonGroupExact => 'Bayt bayt aynı.';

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

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '$seconds saniye',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }
}
