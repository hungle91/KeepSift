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
  String get scanStageAnalyze => '正在分析每张照片';

  @override
  String get scanStageCompare => '正在比较整个图库';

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
  String get compressNotificationTitle => '正在压缩照片';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => '压缩进度';

  @override
  String get compressCancelButton => '取消';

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
  String suggestionTrashTitle(String size) {
    return '回收站占用 $size';
  }

  @override
  String get suggestionTrashBody => '在彻底删除前仍占用空间';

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
  String get resultsTitle => '扫描结果';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '可从 $count 组中释放',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已跳过 $count 个无法读取的项目',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已查看 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => '筛选分组';

  @override
  String get filterAll => '全部';

  @override
  String get filterExact => '100% 相同';

  @override
  String get filterBurst => '连拍';

  @override
  String get filterSimilar => '相似';

  @override
  String groupTitleExact(String size) {
    return '100% 相同 · 可释放 $size';
  }

  @override
  String groupTitleBurst(String size) {
    return '连拍 · 可释放 $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return '相似 · 可释放 $size';
  }

  @override
  String get groupSelectLabel => '选择除保留照片外的所有照片';

  @override
  String get thumbKeep => '保留';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '第 $position 张照片，保留，未选择',
      'selected': '第 $position 张照片，已选择',
      'other': '第 $position 张照片，未选择',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再显示 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => '未发现重复照片';

  @override
  String get resultsHomeButton => '返回首页';

  @override
  String get adLabel => '广告';

  @override
  String get resultsErrorBody => '无法读取扫描结果。未删除任何内容。';

  @override
  String get resultsRescanButton => '重新扫描';

  @override
  String get resultsFilterEmptyExact => '没有 100% 相同的分组了';

  @override
  String get resultsFilterEmptyBurst => '没有连拍分组了';

  @override
  String get resultsFilterEmptyBody => '其他分组仍然存在。';

  @override
  String get resultsShowAll => '显示全部';

  @override
  String get resultsSimilarButton => '在图库中查找相似照片';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选 $count 项',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => '在图库中查找相似照片 · Pro';

  @override
  String whatIfTrashNote(String size) {
    return '在回收站中，$size 仍会占用空间，直到你彻底删除。';
  }

  @override
  String get similarTitle => '相似照片';

  @override
  String get whatIfTrashButton => '移至回收站 · 30 天内可撤销';

  @override
  String similarSummary(String groups) {
    return '$groups。尚未选择。';
  }

  @override
  String whatIfDeleteButton(String size) {
    return '彻底删除 · 立即释放 $size';
  }

  @override
  String get similarEmptyTitle => '未发现相似照片';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '清理 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => '返回结果';

  @override
  String get whatIfBarLabel => '已选项目';

  @override
  String get whatIfClose => '关闭';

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

  @override
  String otherSheetTitle(String size) {
    return '应用、系统和其他 · $size';
  }

  @override
  String get otherSheetIntro => '这是已用空间中扣除照片、视频和音频后的剩余部分。包括：';

  @override
  String get otherSheetApps => '应用及其数据';

  @override
  String get otherSheetSystem => '操作系统';

  @override
  String get otherSheetFiles => '文档和其他文件';

  @override
  String get otherSheetNoListing => 'KeepSift 不会为列出这部分内容而请求权限。';

  @override
  String get otherSheetLimitedWarning => '这部分仍包含应用无权查看的照片和音频。';

  @override
  String get otherSheetPhotosWarning => '这部分仍包含应用无权查看的照片和视频。';

  @override
  String get otherSheetAudioWarning => '这部分仍包含应用无权查看的音频。';

  @override
  String get otherSheetGotIt => '知道了';

  @override
  String compareTitle(int position, int total) {
    return '对比 · $position / $total';
  }

  @override
  String get compareTitleSingle => '照片';

  @override
  String get comparePrevious => '上一张';

  @override
  String get compareNext => '下一张';

  @override
  String get compareErrorTitle => '无法打开照片';

  @override
  String get compareErrorBody => '文件可能已被删除或损坏。';

  @override
  String get compareBack => '返回';

  @override
  String compareInfoTime(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.Hms(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String compareInfoDate(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.yMd(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String groupScreenPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张照片',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => '照片组';

  @override
  String get groupKeepThis => '保留这张照片';

  @override
  String groupSelectPhoto(int position) {
    return '选择第 $position 张照片';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '查看第 $position 张照片，已保留',
      'other': '查看第 $position 张照片',
    });
    return '$_temp0';
  }

  @override
  String groupPhotoInfo(DateTime date, DateTime time, String size) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size';
  }

  @override
  String groupPhotoInfoFolder(
    DateTime date,
    DateTime time,
    String size,
    String folder,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size · $folder';
  }

  @override
  String get groupEmptyTitle => '这个组已不存在';

  @override
  String get groupEmptyBody => '照片已在别处被删除或修改。';

  @override
  String get groupEmptyButton => '返回结果';

  @override
  String get groupErrorTitle => '无法读取这个组';

  @override
  String get groupErrorBody => '没有删除任何内容。';

  @override
  String get compareKeepLower => '改为保留下面的照片';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 项移至回收站',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody => '清空回收站前，或最长 30 天内，可用空间不会增加。';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已移动 $done 项，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '还剩 $left 项',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项无法移动，仍在原处。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => '已立即释放';

  @override
  String get cleanupHeldInTrash => '回收站中占用';

  @override
  String get cleanupEmptyTrashButton => '清空回收站';

  @override
  String get cleanupUndoButton => '撤销';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '重试 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => '完成';

  @override
  String get cleanupTrashing => '正在移至回收站';

  @override
  String get cleanupTrashFailed => '未将任何内容移至回收站。请重试。';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已彻底删除 $count 项',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '可用 $free，共 $total。';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已删除 $done 项，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '还剩 $left 项',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项无法删除，仍在原处。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => '正在删除';

  @override
  String get cleanupDeleteFailed => '删除时出错。请重新扫描以更新列表。';

  @override
  String get cleanupRestoring => '正在恢复';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已恢复 $count 项',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已恢复 $done 项，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left 项仍在回收站',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed => '无法恢复。这些项目仍在回收站中。';

  @override
  String get trashHeldNote => '在回收站中，仍占用空间。系统最多 30 天后将其彻底删除。';

  @override
  String get historyTitle => '清理记录';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '剩余 $days 天',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => '照片';

  @override
  String get trashItemVideo => '视频';

  @override
  String get trashEmptyTitle => '回收站为空';

  @override
  String get trashEmptyBody => '移到这里的项目可在 30 天内恢复。';

  @override
  String get trashErrorTitle => '无法读取回收站';

  @override
  String get trashErrorBody => '没有任何更改。';

  @override
  String get trashNoAccessTitle => '未允许访问照片和视频';

  @override
  String get trashNoAccessBody => '允许访问后即可查看回收站中的内容及其占用的空间。';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => '按大小排序，最大的在前。';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '选择$name';
  }

  @override
  String get categoryEmptyPhotosTitle => '还没有照片';

  @override
  String get categoryEmptyPhotosBody => '这部手机上的照片会显示在这里。';

  @override
  String get categoryEmptyVideosTitle => '还没有视频';

  @override
  String get categoryEmptyVideosBody => '这部手机上的视频会显示在这里。';

  @override
  String get categoryErrorTitle => '无法读取列表';

  @override
  String get categoryErrorBody => '请稍后再试。';

  @override
  String get categoryMoreFailed => '无法加载更多';

  @override
  String get categoryOpenFailed => '没有应用可以打开此文件。';

  @override
  String get categoryNoAccessBody => '允许访问后即可按大小查看照片和视频。';

  @override
  String get categoryAudioNoAccessTitle => '未允许访问音频';

  @override
  String get categoryAudioNoAccessBody => '仅用于此列表。应用的其他部分照常运行。';

  @override
  String get categoryEmptyAudioTitle => '还没有音频文件';

  @override
  String get categoryEmptyAudioBody => '这部手机上的音频文件会显示在这里。';

  @override
  String get categoryItemAudio => '音频文件';

  @override
  String get trashSelectAll => '全选';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选 $count 项',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => '已选项目';

  @override
  String get trashRestoreButton => '恢复';

  @override
  String get trashActionsButton => '删除或恢复';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已彻底删除 $count 项',
    );
    return '$_temp0 · 已释放 $size';
  }

  @override
  String get trashDeleteFailed => '无法删除。列表已重新读取。';

  @override
  String get historyFreedNote => '通过彻底删除释放。移到回收站的不计入。';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · 已释放 $size';
  }

  @override
  String get historyEmptyTitle => '还没有清理记录';

  @override
  String get historyEmptyBody => '每次删除或恢复都会记录在这里。';

  @override
  String get historyErrorTitle => '无法读取清理记录';

  @override
  String get historyErrorBody => '你的照片不受影响。';

  @override
  String get settingsPolicyOffline => '没有网络，暂时无法打开隐私政策。';

  @override
  String get settingsAdChoices => '广告隐私选项';

  @override
  String get settingsAdChoicesOffline => '没有网络，暂时无法打开广告隐私选项。';

  @override
  String get languageTitle => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get translationReportTitle => '报告翻译错误';

  @override
  String get translationReportSubject => 'KeepSift 翻译错误';

  @override
  String translationReportBody(String language, String version) {
    return '页面：\n\n有误的文字：\n\n建议改为：\n\n---\n应用语言：$language\n应用版本：$version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => '一次购买，无需订阅。';

  @override
  String get proColFeature => '功能';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => '包含';

  @override
  String get proFeatureAnalysis => '存储分析、What-if、理由';

  @override
  String get proFeatureDuplicates => '重复照片和连拍照片';

  @override
  String get proFeatureSimilar => '整个图库的相似照片';

  @override
  String get proFeatureAds => '广告';

  @override
  String get proNotIncluded => '不包含';

  @override
  String get proAdsFree => '有';

  @override
  String get proAdsPro => '无';

  @override
  String proBuyButton(String price) {
    return '一次购买 · $price';
  }

  @override
  String get proPriceLoading => '正在获取价格…';

  @override
  String get proPriceError => '无法获取价格。请检查网络连接。';

  @override
  String get proPending => '购买待处理。Google Play 确认后将开通 Pro。';

  @override
  String get proNotFound => '此账号下未找到购买记录。';

  @override
  String get proRestoreFailed => '无法连接 Google Play。请重试。';

  @override
  String get proBuyFailed => '购买未能完成。请重试。';

  @override
  String get proSuccessTitle => 'KeepSift Pro 已开通';

  @override
  String get proSuccessBody => '广告已关闭。';

  @override
  String get proContinue => '继续';

  @override
  String get proRestoreButton => '恢复购买';

  @override
  String get proClose => '关闭';

  @override
  String get settingsProSubtitle => '无广告，一次购买';

  @override
  String get settingsProOwned => '已开通。无广告。';

  @override
  String get settingsProPending => '等待 Google Play 确认';

  @override
  String get proRestoredSnack => '已恢复 Pro';

  @override
  String get settingsSensitivityTitle => '相似照片灵敏度';

  @override
  String get settingsSensitivityBody => '越严格，误判越少。';

  @override
  String get settingsSensitivityLabel => '灵敏度';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => '压缩照片';

  @override
  String get compressLevelLabel => '压缩级别';

  @override
  String get compressLevelSafe => '安全';

  @override
  String get compressLevelBalanced => '均衡';

  @override
  String get compressLevelMax => '最大';

  @override
  String get compressDescSafe => '保留每张照片的完整分辨率、日期和详细信息。';

  @override
  String get compressDescBalanced => '适度减小大小，并保留每张照片的日期和详细信息。';

  @override
  String get compressDescMax => '生成最小的文件，并保留每张照片的日期和详细信息。细节可能会变柔和。';

  @override
  String get compressFilterLabel => '压缩状态';

  @override
  String get compressFilterNot => '未压缩';

  @override
  String get compressFilterDone => '已压缩';

  @override
  String get compressDoneNote => '包括已压缩的原照片及其副本，无法再次压缩。';

  @override
  String get compressBadge => '已压缩';

  @override
  String compressPhotoDone(int position) {
    return '第 $position 张照片，已压缩';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → 约 $after';
  }

  @override
  String get compressKept => '你的原照片保持不变。';

  @override
  String get compressPick => '选择照片以查看估算。';

  @override
  String get compressEstimating => '正在压缩几张照片以估算…';

  @override
  String get compressEstimateFailed => '无法估算可节省的空间。';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '压缩 $count 张照片',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => '正在扫描。扫描结束后即可压缩。';

  @override
  String get compressNoLocation => '压缩副本不会保留拍摄地点，因为未允许读取照片中的位置。';

  @override
  String get compressAllow => '允许';

  @override
  String get compressEmptyTitle => '没有可压缩的照片';

  @override
  String get compressEmptyBody => '你的照片已经很小，或未允许访问。';

  @override
  String get compressAllDoneTitle => '没有剩余可压缩的照片';

  @override
  String get compressAllDoneBody => '已压缩的照片在“已压缩”中。';

  @override
  String get compressViewDone => '查看已压缩的照片';

  @override
  String get compressErrorTitle => '无法读取你的照片';

  @override
  String get compressErrorBody => '未创建或删除任何文件。';

  @override
  String get compressBusy => '正在扫描。请在扫描结束后重试。';

  @override
  String get compressStartFailed => '无法开始压缩。请重试。';

  @override
  String get compressRunTitle => '正在压缩';

  @override
  String compressProgress(int done, int total) {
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
  String get compressPreparing => '正在准备';

  @override
  String get compressProgressLabel => '压缩进度';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已生成 $count 个压缩副本',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => '已保存到 Pictures/KeepSift。';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已压缩 $done 张照片，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '跳过 $skipped 张',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 张照片无法读取。',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 张照片已经足够小，压缩也无法再节省空间。',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '处理 $count 张照片后已停止',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '处理 $count 张照片后空间不足',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已生成的 $count 个副本会保留。',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint => '将原照片移至回收站，再彻底删除，即可腾出空间。';

  @override
  String get compressResultNoAccess => '照片访问权限已被撤销。';

  @override
  String get compressResultFailed => '压缩时出了问题。';

  @override
  String get compressResultOriginals => '原照片，未改动';

  @override
  String get compressResultCopies => '新副本';

  @override
  String compressResultExtra(String size) {
    return '手机现在多占用 $size。原照片彻底删除后，占用空间才会减少。';
  }

  @override
  String get compressTrashOriginalsButton => '将原照片移至回收站';

  @override
  String get compressKeepOriginalsButton => '保留原照片';

  @override
  String get compressCopiesGone => '压缩副本已不存在或已更改，因此保留原照片。';

  @override
  String get compressNoSpaceTitle => '空间不足，无法保存副本';

  @override
  String get compressNoSpaceBody => '你的原照片保持不变。请释放一些空间后重试。';

  @override
  String get compressFailedTitle => '无法压缩照片';

  @override
  String get compressFailedBody => '你的原照片保持不变。未生成任何副本。';

  @override
  String get compressNoAccessBody => '照片访问权限已被撤销。你的原照片保持不变。';

  @override
  String get compressAllSmallTitle => '照片已经足够小';

  @override
  String get compressAllSmallBody => '压缩无法节省空间，因此未生成副本。你的原照片保持不变。';

  @override
  String get homeToolsTitle => '工具';

  @override
  String get proFeatureCompress => '压缩照片以节省空间';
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
      other: '$count 張相似相片。',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => '保留的相片已加入最愛。';

  @override
  String reasonKeepOriginal(String bucket) {
    return '保留的相片是 $bucket 中的原始相片。';
  }

  @override
  String get reasonKeepHighestResolution => '保留的相片解析度最高。';

  @override
  String reasonKeepSharpest(String size) {
    return '保留的相片最清晰，$size。';
  }

  @override
  String reasonKeepLargest(String size) {
    return '保留的相片最大，$size。';
  }

  @override
  String get reasonKeepEarliest => '保留的相片是最早的副本。';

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
    return '$_temp0內拍攝的 $count 張相片。';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes 分鐘',
    );
    return '$_temp0內拍攝的 $count 張相片。';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小時',
    );
    return '$_temp0內拍攝的 $count 張相片。';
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
  String get storageErrorBanner => '無法讀取儲存空間。正在顯示上次的數值。';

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
  String get scanStageAnalyze => '正在分析每張相片';

  @override
  String get scanStageCompare => '正在比較整個相簿';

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
  String get compressNotificationTitle => '正在壓縮相片';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => '壓縮進度';

  @override
  String get compressCancelButton => '取消';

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
      other: '$count 組重複相片 · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => '上次掃描的結果';

  @override
  String suggestionTrashTitle(String size) {
    return '垃圾桶仍佔用 $size';
  }

  @override
  String get suggestionTrashBody => '在永久刪除前仍會佔用空間';

  @override
  String get neverScannedTitle => '尚未掃描';

  @override
  String get neverScannedBody => '掃描以找出重複相片和連拍相片。相片不會離開你的裝置。';

  @override
  String get noDuplicatesTitle => '未發現重複';

  @override
  String get noDuplicatesBody => '上次掃描沒有發現重複相片或連拍相片。';

  @override
  String get limitedAccessBanner => '你只允許存取部分相片。數值和掃描結果不完整。';

  @override
  String get limitedAccessAllowAll => '全部允許';

  @override
  String get resultsTitle => '掃描結果';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '可從 $count 組中釋出',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已略過 $count 個無法讀取的項目',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已查看 $count 張相片',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => '篩選群組';

  @override
  String get filterAll => '全部';

  @override
  String get filterExact => '100% 相同';

  @override
  String get filterBurst => '連拍';

  @override
  String get filterSimilar => '相似';

  @override
  String groupTitleExact(String size) {
    return '100% 相同 · 可釋出 $size';
  }

  @override
  String groupTitleBurst(String size) {
    return '連拍 · 可釋出 $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return '相似 · 可釋出 $size';
  }

  @override
  String get groupSelectLabel => '選取保留相片以外的所有相片';

  @override
  String get thumbKeep => '保留';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '第 $position 張相片，保留，未選取',
      'selected': '第 $position 張相片，已選取',
      'other': '第 $position 張相片，未選取',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再顯示 $count 張相片',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => '未發現重複相片';

  @override
  String get resultsHomeButton => '返回首頁';

  @override
  String get adLabel => '廣告';

  @override
  String get resultsErrorBody => '無法讀取掃描結果。未刪除任何內容。';

  @override
  String get resultsRescanButton => '重新掃描';

  @override
  String get resultsFilterEmptyExact => '沒有 100% 相同的群組了';

  @override
  String get resultsFilterEmptyBurst => '沒有連拍群組了';

  @override
  String get resultsFilterEmptyBody => '其他群組仍然存在。';

  @override
  String get resultsShowAll => '顯示全部';

  @override
  String get resultsSimilarButton => '在相簿中尋找相似相片';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選 $count 個項目',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => '在相簿中尋找相似相片 · Pro';

  @override
  String whatIfTrashNote(String size) {
    return '在垃圾桶中，$size 仍會佔用空間，直到你永久刪除。';
  }

  @override
  String get similarTitle => '相似相片';

  @override
  String get whatIfTrashButton => '移至垃圾桶 · 30 天內可復原';

  @override
  String similarSummary(String groups) {
    return '$groups。尚未選取。';
  }

  @override
  String whatIfDeleteButton(String size) {
    return '永久刪除 · 立即釋出 $size';
  }

  @override
  String get similarEmptyTitle => '未發現相似相片';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '清理 $count 個項目',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => '返回結果';

  @override
  String get whatIfBarLabel => '已選項目';

  @override
  String get whatIfClose => '關閉';

  @override
  String get homeNoAccessTitle => '沒有檢視相片的權限';

  @override
  String get homeNoAccessBody => '允許存取以尋找重複項目。相片不會離開你的手機。';

  @override
  String get homeNoAccessButton => '授予權限';

  @override
  String get audioNotGrantedNote => '未授予音訊權限，因此這部分計入「應用程式、系統及其他」。';

  @override
  String get viewProgressButton => '查看進度';

  @override
  String otherSheetTitle(String size) {
    return '應用程式、系統及其他 · $size';
  }

  @override
  String get otherSheetIntro => '這是已用空間扣除相片、影片和音訊後的剩餘部分。包括：';

  @override
  String get otherSheetApps => '應用程式及其資料';

  @override
  String get otherSheetSystem => '作業系統';

  @override
  String get otherSheetFiles => '文件和其他檔案';

  @override
  String get otherSheetNoListing => 'KeepSift 不會為列出這部分內容而要求權限。';

  @override
  String get otherSheetLimitedWarning => '這部分仍包含應用程式無權查看的相片和音訊。';

  @override
  String get otherSheetPhotosWarning => '這部分仍包含應用程式無權查看的相片和影片。';

  @override
  String get otherSheetAudioWarning => '這部分仍包含應用程式無權查看的音訊。';

  @override
  String get otherSheetGotIt => '我知道了';

  @override
  String compareTitle(int position, int total) {
    return '比較 · $position / $total';
  }

  @override
  String get compareTitleSingle => '相片';

  @override
  String get comparePrevious => '上一張';

  @override
  String get compareNext => '下一張';

  @override
  String get compareErrorTitle => '無法開啟相片';

  @override
  String get compareErrorBody => '檔案可能已被刪除或損毀。';

  @override
  String get compareBack => '返回';

  @override
  String compareInfoTime(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.Hms(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String compareInfoDate(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.yMd(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String groupScreenPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 張相片',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => '相片群組';

  @override
  String get groupKeepThis => '保留這張相片';

  @override
  String groupSelectPhoto(int position) {
    return '選取第 $position 張相片';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '檢視第 $position 張相片，已保留',
      'other': '檢視第 $position 張相片',
    });
    return '$_temp0';
  }

  @override
  String groupPhotoInfo(DateTime date, DateTime time, String size) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size';
  }

  @override
  String groupPhotoInfoFolder(
    DateTime date,
    DateTime time,
    String size,
    String folder,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size · $folder';
  }

  @override
  String get groupEmptyTitle => '這個群組已不存在';

  @override
  String get groupEmptyBody => '相片已在別處被刪除或修改。';

  @override
  String get groupEmptyButton => '返回結果';

  @override
  String get groupErrorTitle => '無法讀取這個群組';

  @override
  String get groupErrorBody => '沒有刪除任何內容。';

  @override
  String get compareKeepLower => '改為保留下面的相片';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已將 $count 個項目移至垃圾桶',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody => '清空垃圾桶前，或最長 30 天內，可用空間不會增加。';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已移動 $done 個項目，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '還剩 $left 個',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法移動，仍在原處。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => '已立即釋出';

  @override
  String get cleanupHeldInTrash => '垃圾桶中佔用';

  @override
  String get cleanupEmptyTrashButton => '清空垃圾桶';

  @override
  String get cleanupUndoButton => '復原';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '重試 $count 個項目',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => '完成';

  @override
  String get cleanupTrashing => '正在移至垃圾桶';

  @override
  String get cleanupTrashFailed => '未將任何項目移至垃圾桶。請再試一次。';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已永久刪除 $count 個項目',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '可用 $free，共 $total。';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已刪除 $done 個項目，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '還剩 $left 個',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個項目無法刪除，仍在原處。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => '正在刪除';

  @override
  String get cleanupDeleteFailed => '刪除時發生錯誤。請重新掃描以更新清單。';

  @override
  String get cleanupRestoring => '正在還原';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已還原 $count 個項目',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已還原 $done 個項目，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left 個仍在垃圾桶',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed => '無法還原。這些項目仍在垃圾桶中。';

  @override
  String get trashHeldNote => '在垃圾桶中，仍佔用空間。系統最多 30 天後會將其永久刪除。';

  @override
  String get historyTitle => '清理紀錄';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '剩餘 $days 天',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => '相片';

  @override
  String get trashItemVideo => '影片';

  @override
  String get trashEmptyTitle => '垃圾桶是空的';

  @override
  String get trashEmptyBody => '移到這裡的項目可在 30 天內還原。';

  @override
  String get trashErrorTitle => '無法讀取垃圾桶';

  @override
  String get trashErrorBody => '沒有任何變更。';

  @override
  String get trashNoAccessTitle => '尚未允許存取相片和影片';

  @override
  String get trashNoAccessBody => '允許存取後即可查看垃圾桶中的內容及其佔用的空間。';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => '依大小排序，最大的在前。';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '選取$name';
  }

  @override
  String get categoryEmptyPhotosTitle => '尚無相片';

  @override
  String get categoryEmptyPhotosBody => '這支手機上的相片會顯示在這裡。';

  @override
  String get categoryEmptyVideosTitle => '尚無影片';

  @override
  String get categoryEmptyVideosBody => '這支手機上的影片會顯示在這裡。';

  @override
  String get categoryErrorTitle => '無法讀取清單';

  @override
  String get categoryErrorBody => '請稍後再試。';

  @override
  String get categoryMoreFailed => '無法載入更多';

  @override
  String get categoryOpenFailed => '沒有應用程式可以開啟這個檔案。';

  @override
  String get categoryNoAccessBody => '允許存取後即可依大小查看相片和影片。';

  @override
  String get categoryAudioNoAccessTitle => '未允許存取音訊';

  @override
  String get categoryAudioNoAccessBody => '僅用於這份清單。應用程式的其他部分照常運作。';

  @override
  String get categoryEmptyAudioTitle => '還沒有音訊檔案';

  @override
  String get categoryEmptyAudioBody => '這支手機上的音訊檔案會顯示在這裡。';

  @override
  String get categoryItemAudio => '音訊檔案';

  @override
  String get trashSelectAll => '全選';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已選 $count 個項目',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => '已選項目';

  @override
  String get trashRestoreButton => '還原';

  @override
  String get trashActionsButton => '刪除或還原';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已永久刪除 $count 個項目',
    );
    return '$_temp0 · 已釋出 $size';
  }

  @override
  String get trashDeleteFailed => '無法刪除。清單已重新讀取。';

  @override
  String get historyFreedNote => '透過永久刪除釋出。移到垃圾桶的不計入。';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · 已釋出 $size';
  }

  @override
  String get historyEmptyTitle => '還沒有清理紀錄';

  @override
  String get historyEmptyBody => '每次刪除或還原都會記錄在這裡。';

  @override
  String get historyErrorTitle => '無法讀取清理紀錄';

  @override
  String get historyErrorBody => '你的相片不受影響。';

  @override
  String get settingsPolicyOffline => '沒有網路，暫時無法開啟隱私權政策。';

  @override
  String get settingsAdChoices => '廣告隱私選項';

  @override
  String get settingsAdChoicesOffline => '沒有網路，暫時無法開啟廣告隱私選項。';

  @override
  String get languageTitle => '語言';

  @override
  String get languageSystem => '系統預設';

  @override
  String get translationReportTitle => '回報翻譯錯誤';

  @override
  String get translationReportSubject => 'KeepSift 翻譯錯誤';

  @override
  String translationReportBody(String language, String version) {
    return '畫面：\n\n有誤的文字：\n\n建議改為：\n\n---\n應用程式語言：$language\n應用程式版本：$version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => '一次購買，無需訂閱。';

  @override
  String get proColFeature => '功能';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => '包含';

  @override
  String get proFeatureAnalysis => '儲存空間分析、What-if、理由';

  @override
  String get proFeatureDuplicates => '重複相片與連拍相片';

  @override
  String get proFeatureSimilar => '整個相簿的相似相片';

  @override
  String get proFeatureAds => '廣告';

  @override
  String get proNotIncluded => '不包含';

  @override
  String get proAdsFree => '有';

  @override
  String get proAdsPro => '無';

  @override
  String proBuyButton(String price) {
    return '一次購買 · $price';
  }

  @override
  String get proPriceLoading => '正在取得價格…';

  @override
  String get proPriceError => '無法取得價格。請檢查網路連線。';

  @override
  String get proPending => '購買待處理。Google Play 確認後會開通 Pro。';

  @override
  String get proNotFound => '此帳戶下找不到購買紀錄。';

  @override
  String get proRestoreFailed => '無法連線至 Google Play。請再試一次。';

  @override
  String get proBuyFailed => '購買未能完成。請再試一次。';

  @override
  String get proSuccessTitle => 'KeepSift Pro 已開通';

  @override
  String get proSuccessBody => '廣告已關閉。';

  @override
  String get proContinue => '繼續';

  @override
  String get proRestoreButton => '還原購買';

  @override
  String get proClose => '關閉';

  @override
  String get settingsProSubtitle => '無廣告，一次購買';

  @override
  String get settingsProOwned => '已開通。無廣告。';

  @override
  String get settingsProPending => '等待 Google Play 確認';

  @override
  String get proRestoredSnack => '已還原 Pro';

  @override
  String get settingsSensitivityTitle => '相似相片靈敏度';

  @override
  String get settingsSensitivityBody => '越嚴格，誤判越少。';

  @override
  String get settingsSensitivityLabel => '靈敏度';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => '壓縮相片';

  @override
  String get compressLevelLabel => '壓縮等級';

  @override
  String get compressLevelSafe => '安全';

  @override
  String get compressLevelBalanced => '均衡';

  @override
  String get compressLevelMax => '最大';

  @override
  String get compressDescSafe => '保留每張相片的完整解析度、日期和詳細資訊。';

  @override
  String get compressDescBalanced => '適度縮小檔案，並保留每張相片的日期和詳細資訊。';

  @override
  String get compressDescMax => '產生最小的檔案，並保留每張相片的日期和詳細資訊。細節可能會變柔和。';

  @override
  String get compressFilterLabel => '壓縮狀態';

  @override
  String get compressFilterNot => '未壓縮';

  @override
  String get compressFilterDone => '已壓縮';

  @override
  String get compressDoneNote => '包含已壓縮的原始相片及其副本，無法再次壓縮。';

  @override
  String get compressBadge => '已壓縮';

  @override
  String compressPhotoDone(int position) {
    return '第 $position 張相片，已壓縮';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → 約 $after';
  }

  @override
  String get compressKept => '你的原始相片維持不變。';

  @override
  String get compressPick => '選取相片以查看估算。';

  @override
  String get compressEstimating => '正在壓縮幾張相片以進行估算…';

  @override
  String get compressEstimateFailed => '無法估算可節省的空間。';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '壓縮 $count 張相片',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => '正在掃描。掃描結束後即可壓縮。';

  @override
  String get compressNoLocation => '壓縮副本不會保留拍攝地點，因為未允許讀取相片中的位置。';

  @override
  String get compressAllow => '允許';

  @override
  String get compressEmptyTitle => '沒有可壓縮的相片';

  @override
  String get compressEmptyBody => '你的相片已經很小，或未允許存取。';

  @override
  String get compressAllDoneTitle => '沒有剩餘可壓縮的相片';

  @override
  String get compressAllDoneBody => '已壓縮的相片在「已壓縮」中。';

  @override
  String get compressViewDone => '查看已壓縮的相片';

  @override
  String get compressErrorTitle => '無法讀取你的相片';

  @override
  String get compressErrorBody => '未建立或刪除任何檔案。';

  @override
  String get compressBusy => '正在掃描。請在掃描結束後重試。';

  @override
  String get compressStartFailed => '無法開始壓縮。請重試。';

  @override
  String get compressRunTitle => '正在壓縮';

  @override
  String compressProgress(int done, int total) {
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
  String get compressPreparing => '準備中';

  @override
  String get compressProgressLabel => '壓縮進度';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已建立 $count 個壓縮副本',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => '已儲存至 Pictures/KeepSift。';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '已壓縮 $done 張相片，',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '略過 $skipped 張',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 張相片無法讀取。',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 張相片已經夠小，壓縮也無法再節省空間。',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '處理 $count 張相片後已停止',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '處理 $count 張相片後空間不足',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已建立的 $count 個副本會保留。',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint => '將原始相片移至垃圾桶，再永久刪除，即可騰出空間。';

  @override
  String get compressResultNoAccess => '相片存取權已被撤銷。';

  @override
  String get compressResultFailed => '壓縮時發生問題。';

  @override
  String get compressResultOriginals => '原始相片，未變更';

  @override
  String get compressResultCopies => '新副本';

  @override
  String compressResultExtra(String size) {
    return '手機現在多佔用 $size。原始相片永久刪除後，佔用空間才會減少。';
  }

  @override
  String get compressTrashOriginalsButton => '將原始相片移至垃圾桶';

  @override
  String get compressKeepOriginalsButton => '保留原始相片';

  @override
  String get compressCopiesGone => '壓縮副本已不存在或已變更，因此保留原始相片。';

  @override
  String get compressNoSpaceTitle => '空間不足，無法儲存副本';

  @override
  String get compressNoSpaceBody => '你的原始相片維持不變。請釋出一些空間後再試一次。';

  @override
  String get compressFailedTitle => '無法壓縮相片';

  @override
  String get compressFailedBody => '你的原始相片維持不變。未建立任何副本。';

  @override
  String get compressNoAccessBody => '相片存取權已被撤銷。你的原始相片維持不變。';

  @override
  String get compressAllSmallTitle => '相片已經夠小';

  @override
  String get compressAllSmallBody => '壓縮無法節省空間，因此未建立副本。你的原始相片維持不變。';

  @override
  String get homeToolsTitle => '工具';

  @override
  String get proFeatureCompress => '壓縮相片以節省空間';
}
