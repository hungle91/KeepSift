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

  @override
  String get scanTitle => '正在扫描';

  @override
  String get scanPreparing => '正在准备';

  @override
  String get scanStageIndexing => '正在为图库建立索引';

  @override
  String get scanStageQuickHash => '正在比较内容';

  @override
  String get scanStageFullHash => '正在确认相同照片';

  @override
  String get scanStageBurst => '正在查找连拍照片';

  @override
  String get scanBackgroundNotify => '你可以离开此页面。扫描会继续运行，并显示在通知中。';

  @override
  String get scanBackground => '你可以离开此页面。扫描会继续运行。';

  @override
  String get scanNotifyButton => '在通知中显示进度';

  @override
  String get scanCancelButton => '取消';

  @override
  String get scanNotificationTitle => '正在扫描照片';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => '扫描进度';

  @override
  String get scanErrorTitle => '扫描已停止';

  @override
  String get scanNoAccessBody => '照片访问权限已被撤销。未删除任何内容。';

  @override
  String get scanFailedBody => '扫描时出错。未删除任何内容。';

  @override
  String get scanGrantAccessButton => '重新授予权限';

  @override
  String get scanProgressLabel => '扫描进度';

  @override
  String scanProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString';
  }

  @override
  String get onboardingTitle => '了解手机为什么满了';

  @override
  String get onboardingPermissionTitle => '需要访问照片和视频';

  @override
  String get onboardingPermissionBody => '用于测量空间并查找重复项。';

  @override
  String get onboardingPrivacyTitle => '照片不会离开手机';

  @override
  String get onboardingPrivacyBody => '所有分析都在手机上运行。';

  @override
  String get onboardingControlTitle => '删除什么由你决定';

  @override
  String get onboardingControlBody => '未经你确认，不会删除任何内容。';

  @override
  String get onboardingAnalyticsTitle => '发送匿名数据';

  @override
  String get onboardingAnalyticsBody => '仅包含使用次数和错误，不含文件名或照片。';

  @override
  String get onboardingPolicyLink => '隐私政策';

  @override
  String get onboardingLater => '稍后';

  @override
  String get onboardingAllow => '允许访问照片和视频';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 组重复照片 · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => '上次扫描的结果';

  @override
  String get neverScannedTitle => '尚未扫描';

  @override
  String get neverScannedBody => '扫描以查找重复照片和连拍照片。照片不会离开你的设备。';

  @override
  String get noDuplicatesTitle => '未发现重复';

  @override
  String get noDuplicatesBody => '上次扫描没有发现重复照片或连拍照片。';

  @override
  String get limitedAccessBanner => '你只允许了部分照片。数据和扫描结果不完整。';

  @override
  String get limitedAccessAllowAll => '全部允许';

  @override
  String get homeNoAccessTitle => '没有查看照片的权限';

  @override
  String get homeNoAccessBody => '允许访问以查找重复项。照片不会离开你的手机。';

  @override
  String get homeNoAccessButton => '授予权限';

  @override
  String get audioNotGrantedNote => '未授予音频权限，因此这部分计入“应用、系统和其他”。';

  @override
  String get viewProgressButton => '查看进度';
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

  @override
  String get scanTitle => '掃描中';

  @override
  String get scanPreparing => '準備中';

  @override
  String get scanStageIndexing => '正在為相簿建立索引';

  @override
  String get scanStageQuickHash => '正在比對內容';

  @override
  String get scanStageFullHash => '正在確認相同相片';

  @override
  String get scanStageBurst => '正在尋找連拍相片';

  @override
  String get scanBackgroundNotify => '你可以離開此畫面。掃描會繼續執行，並顯示在通知中。';

  @override
  String get scanBackground => '你可以離開此畫面。掃描會繼續執行。';

  @override
  String get scanNotifyButton => '在通知中顯示進度';

  @override
  String get scanCancelButton => '取消';

  @override
  String get scanNotificationTitle => '正在掃描相片';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => '掃描進度';

  @override
  String get scanErrorTitle => '掃描已停止';

  @override
  String get scanNoAccessBody => '相片存取權已被撤銷。未刪除任何內容。';

  @override
  String get scanFailedBody => '掃描時發生錯誤。未刪除任何內容。';

  @override
  String get scanGrantAccessButton => '重新授予權限';

  @override
  String get scanProgressLabel => '掃描進度';

  @override
  String scanProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString';
  }

  @override
  String get onboardingTitle => '了解手機為什麼滿了';

  @override
  String get onboardingPermissionTitle => '需要存取相片和影片';

  @override
  String get onboardingPermissionBody => '用於測量空間並尋找重複項目。';

  @override
  String get onboardingPrivacyTitle => '相片不會離開手機';

  @override
  String get onboardingPrivacyBody => '所有分析都在手機上執行。';

  @override
  String get onboardingControlTitle => '刪除什麼由你決定';

  @override
  String get onboardingControlBody => '未經你確認，不會刪除任何內容。';

  @override
  String get onboardingAnalyticsTitle => '傳送匿名資料';

  @override
  String get onboardingAnalyticsBody => '僅包含使用次數和錯誤，不含檔案名稱或相片。';

  @override
  String get onboardingPolicyLink => '隱私權政策';

  @override
  String get onboardingLater => '稍後';

  @override
  String get onboardingAllow => '允許存取相片和影片';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 組重複照片 · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => '上次掃描的結果';

  @override
  String get neverScannedTitle => '尚未掃描';

  @override
  String get neverScannedBody => '掃描以找出重複照片和連拍照片。照片不會離開你的裝置。';

  @override
  String get noDuplicatesTitle => '未發現重複';

  @override
  String get noDuplicatesBody => '上次掃描沒有發現重複照片或連拍照片。';

  @override
  String get limitedAccessBanner => '你只允許了部分照片。數據和掃描結果不完整。';

  @override
  String get limitedAccessAllowAll => '全部允許';

  @override
  String get homeNoAccessTitle => '沒有檢視相片的權限';

  @override
  String get homeNoAccessBody => '允許存取以尋找重複項目。相片不會離開你的手機。';

  @override
  String get homeNoAccessButton => '授予權限';

  @override
  String get audioNotGrantedNote => '未授予音訊權限，因此這部分計入「應用程式、系統和其他」。';

  @override
  String get viewProgressButton => '查看進度';
}
