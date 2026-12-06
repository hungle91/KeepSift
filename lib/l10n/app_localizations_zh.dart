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
  String get navHome => '首页';

  @override
  String get navTrash => '回收站';

  @override
  String get navSettings => '设置';

  @override
  String get reasonGroupExact => '逐字节完全相同。';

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

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '$_temp0内拍摄的 $count 张照片。';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分钟',
    );
    return '$_temp0内拍摄的 $count 张照片。';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    return '$_temp0内拍摄的 $count 张照片。';
  }

  @override
  String storageFree(String size) {
    return '可用 $size';
  }

  @override
  String storageUsed(String used, String total) {
    return '已用 $used，共 $total';
  }

  @override
  String get categoryImages => '照片';

  @override
  String get categoryVideos => '视频';

  @override
  String get categoryAudio => '音频';

  @override
  String get categoryOther => '应用、系统和其他';

  @override
  String get categoryNoPermission => '未授权';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return '照片 $images，视频 $videos，音频 $audio，其他 $other，可用 $free';
  }

  @override
  String get rulerAudioNotMeasured => '未测量';

  @override
  String get storageErrorBanner => '无法读取存储空间。正在显示上次的数据。';

  @override
  String get storageErrorTitle => '无法读取存储空间';

  @override
  String get storageErrorBody => '读取手机存储空间时出错。请重试。';

  @override
  String get retryButton => '重试';

  @override
  String get loadingLabel => '正在加载';
}

/// The translations for Chinese, as used in Taiwan, using the Han script (`zh_Hant_TW`).
class AppLocalizationsZhHantTw extends AppLocalizationsZh {
  AppLocalizationsZhHantTw() : super('zh_Hant_TW');

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => '掃描';

  @override
  String get navHome => '首頁';

  @override
  String get navTrash => '垃圾桶';

  @override
  String get navSettings => '設定';

  @override
  String get reasonGroupExact => '逐位元組完全相同。';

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

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '$_temp0內拍攝的 $count 張照片。';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0內拍攝的 $count 張照片。';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小時',
    );
    return '$_temp0內拍攝的 $count 張照片。';
  }

  @override
  String storageFree(String size) {
    return '可用 $size';
  }

  @override
  String storageUsed(String used, String total) {
    return '已使用 $used，共 $total';
  }

  @override
  String get categoryImages => '相片';

  @override
  String get categoryVideos => '影片';

  @override
  String get categoryAudio => '音訊';

  @override
  String get categoryOther => '應用程式、系統及其他';

  @override
  String get categoryNoPermission => '未授權';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return '相片 $images，影片 $videos，音訊 $audio，其他 $other，可用 $free';
  }

  @override
  String get rulerAudioNotMeasured => '未測量';

  @override
  String get storageErrorBanner => '無法讀取儲存空間。正在顯示上次的數據。';

  @override
  String get storageErrorTitle => '無法讀取儲存空間';

  @override
  String get storageErrorBody => '讀取手機儲存空間時發生錯誤。請再試一次。';

  @override
  String get retryButton => '重試';

  @override
  String get loadingLabel => '載入中';
}
