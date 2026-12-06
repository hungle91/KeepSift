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
  String get navHome => 'หน้าแรก';

  @override
  String get navTrash => 'ถังขยะ';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get reasonGroupExact => 'เหมือนกันทุกไบต์';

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
      seconds,
      locale: localeName,
      other: '$seconds วินาที',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }
}
