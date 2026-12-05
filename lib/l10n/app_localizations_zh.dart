// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => '扫描';

  @override
  String get reasonGroupExact => '逐字节完全相同。';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$duration内拍摄的 $count 张照片。',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张相似照片。',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => '保留的照片已收藏。';

  @override
  String reasonKeepOriginal(String bucket) {
    return '保留的照片是 $bucket 中的原图。';
  }

  @override
  String get reasonKeepHighestResolution => '保留的照片分辨率最高。';

  @override
  String reasonKeepSharpest(String size) {
    return '保留的照片最清晰，$size。';
  }

  @override
  String reasonKeepLargest(String size) {
    return '保留的照片最大，$size。';
  }

  @override
  String get reasonKeepEarliest => '保留的照片是最早的副本。';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小时',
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

/// The translations for Chinese, as used in Taiwan, using the Han script (`zh_Hant_TW`).
class AppLocalizationsZhHantTw extends AppLocalizationsZh {
  AppLocalizationsZhHantTw() : super('zh_Hant_TW');

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => '掃描';

  @override
  String get reasonGroupExact => '逐位元組完全相同。';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$duration內拍攝的 $count 張照片。',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 張相似照片。',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => '保留的照片已加入最愛。';

  @override
  String reasonKeepOriginal(String bucket) {
    return '保留的照片是 $bucket 中的原始照片。';
  }

  @override
  String get reasonKeepHighestResolution => '保留的照片解析度最高。';

  @override
  String reasonKeepSharpest(String size) {
    return '保留的照片最清晰，$size。';
  }

  @override
  String reasonKeepLargest(String size) {
    return '保留的照片最大，$size。';
  }

  @override
  String get reasonKeepEarliest => '保留的照片是最早的副本。';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 秒',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 小時',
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
