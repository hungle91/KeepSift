// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'فحص';

  @override
  String get reasonGroupExact => 'متطابقة بايتًا ببايت.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة التُقطت خلال $duration.',
      many: '$count صورة التُقطت خلال $duration.',
      few: '$count صور التُقطت خلال $duration.',
      two: 'صورتان التُقطتا خلال $duration.',
      one: 'صورة واحدة التُقطت خلال $duration.',
      zero: '$count صورة التُقطت خلال $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة متشابهة.',
      many: '$count صورة متشابهة.',
      few: '$count صور متشابهة.',
      two: 'صورتان متشابهتان.',
      one: 'صورة واحدة متشابهة.',
      zero: '$count صورة متشابهة.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'الصورة المحتفَظ بها من المفضّلة.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'الصورة المحتفَظ بها هي الأصل في $bucket.';
  }

  @override
  String get reasonKeepHighestResolution => 'الصورة المحتفَظ بها بأعلى دقة.';

  @override
  String reasonKeepSharpest(String size) {
    return 'الصورة المحتفَظ بها هي الأوضح، $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'الصورة المحتفَظ بها هي الأكبر، $size.';
  }

  @override
  String get reasonKeepEarliest => 'الصورة المحتفَظ بها هي أقدم نسخة.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ثانية',
      many: '$count ثانية',
      few: '$count ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: '$count ثانية',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      many: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
      zero: '$count دقيقة',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ساعة',
      many: '$count ساعة',
      few: '$count ساعات',
      two: 'ساعتين',
      one: 'ساعة واحدة',
      zero: '$count ساعة',
    );
    return '$_temp0';
  }

  @override
  String sizeBytes(String value) {
    return '$value ب';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value ك.ب';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value م.ب';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value غ.ب';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '$group $keeper';
  }
}
