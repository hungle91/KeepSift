// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'สแกน';

  @override
  String get reasonGroupExact => 'เหมือนกันทุกไบต์';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รูปที่ถ่ายภายใน $duration',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รูปที่คล้ายกัน $count รูป',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'รูปที่เก็บไว้เป็นรายการโปรด';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'รูปที่เก็บไว้เป็นต้นฉบับใน $bucket';
  }

  @override
  String get reasonKeepHighestResolution => 'รูปที่เก็บไว้มีความละเอียดสูงสุด';

  @override
  String reasonKeepSharpest(String size) {
    return 'รูปที่เก็บไว้คมชัดที่สุด $size';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'รูปที่เก็บไว้มีขนาดใหญ่ที่สุด $size';
  }

  @override
  String get reasonKeepEarliest => 'รูปที่เก็บไว้เป็นสำเนาที่เก่าที่สุด';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วินาที',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count นาที',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ชั่วโมง',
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
