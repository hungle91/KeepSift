// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'スキャン';

  @override
  String get reasonGroupExact => 'バイト単位で同一です。';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$duration以内に撮影された$count枚の写真。',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '似ている写真$count枚。',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => '残す写真はお気に入りです。';

  @override
  String reasonKeepOriginal(String bucket) {
    return '残す写真は$bucketのオリジナルです。';
  }

  @override
  String get reasonKeepHighestResolution => '残す写真は解像度が最も高いです。';

  @override
  String reasonKeepSharpest(String size) {
    return '残す写真が最も鮮明です（$size）。';
  }

  @override
  String reasonKeepLargest(String size) {
    return '残す写真が最も大きいです（$size）。';
  }

  @override
  String get reasonKeepEarliest => '残す写真は最も古いコピーです。';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count分',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count時間',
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
    return '$group$keeper';
  }
}
