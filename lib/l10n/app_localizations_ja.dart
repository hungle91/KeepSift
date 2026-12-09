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
  String get navHome => 'ホーム';

  @override
  String get navTrash => 'ゴミ箱';

  @override
  String get navSettings => '設定';

  @override
  String get reasonGroupExact => 'バイト単位で同一です。';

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
      other: '$seconds秒',
    );
    return '$_temp0以内に撮影された$count枚の写真。';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分',
    );
    return '$_temp0以内に撮影された$count枚の写真。';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間',
    );
    return '$_temp0以内に撮影された$count枚の写真。';
  }

  @override
  String storageFree(String size) {
    return '空き $size';
  }

  @override
  String storageUsed(String used, String total) {
    return '$total中 $used 使用';
  }

  @override
  String get categoryImages => '写真';

  @override
  String get categoryVideos => '動画';

  @override
  String get categoryAudio => '音声';

  @override
  String get categoryOther => 'アプリ、システム、その他';

  @override
  String get categoryNoPermission => '許可されていません';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return '写真 $images、動画 $videos、音声 $audio、その他 $other、空き $free';
  }

  @override
  String get rulerAudioNotMeasured => '未計測';

  @override
  String get storageErrorBanner => 'ストレージを読み取れませんでした。前回の数値を表示しています。';

  @override
  String get storageErrorTitle => 'ストレージを読み取れません';

  @override
  String get storageErrorBody => '端末のストレージの読み取り中に問題が発生しました。もう一度お試しください。';

  @override
  String get retryButton => '再試行';

  @override
  String get loadingLabel => '読み込み中';

  @override
  String get scanTitle => 'スキャン中';

  @override
  String get scanPreparing => '準備中';

  @override
  String get scanStageIndexing => 'ライブラリをインデックス化';

  @override
  String get scanStageQuickHash => '内容を比較';

  @override
  String get scanStageFullHash => '同一の写真を確認';

  @override
  String get scanStageBurst => '連続撮影を検索';

  @override
  String get scanStageAnalyze => '写真を1枚ずつ分析';

  @override
  String get scanStageCompare => 'ライブラリ全体を比較';

  @override
  String get scanBackgroundNotify => 'この画面を離れても大丈夫です。スキャンは続行され、通知に表示されます。';

  @override
  String get scanBackground => 'この画面を離れても大丈夫です。スキャンは続行されます。';

  @override
  String get scanNotifyButton => '進捗を通知で表示';

  @override
  String get scanCancelButton => 'キャンセル';

  @override
  String get scanNotificationTitle => '写真をスキャン中';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'スキャンの進捗';

  @override
  String get compressNotificationTitle => '写真を圧縮中';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => '圧縮の進捗';

  @override
  String get compressCancelButton => 'キャンセル';

  @override
  String get scanErrorTitle => 'スキャンが停止しました';

  @override
  String get scanNoAccessBody => '写真へのアクセスが取り消されました。何も削除されていません。';

  @override
  String get scanFailedBody => 'スキャン中にエラーが発生しました。何も削除されていません。';

  @override
  String get scanGrantAccessButton => 'アクセスを再度許可';

  @override
  String get scanProgressLabel => 'スキャンの進捗';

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
  String get onboardingTitle => 'スマホがいっぱいの理由を確認';

  @override
  String get onboardingPermissionTitle => '写真と動画へのアクセスが必要です';

  @override
  String get onboardingPermissionBody => '容量を調べ、重複を見つけるために使います。';

  @override
  String get onboardingPrivacyTitle => '写真は端末の外に出ません';

  @override
  String get onboardingPrivacyBody => '分析はすべて端末内で行います。';

  @override
  String get onboardingControlTitle => '削除するものはあなたが決めます';

  @override
  String get onboardingControlBody => '確認するまで何も削除されません。';

  @override
  String get onboardingAnalyticsTitle => '匿名データを送信';

  @override
  String get onboardingAnalyticsBody => '利用回数とエラーのみ。ファイル名や写真は含みません。';

  @override
  String get onboardingPolicyLink => 'プライバシーポリシー';

  @override
  String get onboardingLater => 'あとで';

  @override
  String get onboardingAllow => '写真と動画へのアクセスを許可';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '重複写真 $count グループ · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => '前回のスキャン結果';

  @override
  String suggestionTrashTitle(String size) {
    return 'ゴミ箱に $size 残っています';
  }

  @override
  String get suggestionTrashBody => '完全に削除するまで容量を使い続けます';

  @override
  String get neverScannedTitle => 'まだスキャンしていません';

  @override
  String get neverScannedBody =>
      'スキャンして、重複写真や連続撮影の写真を見つけましょう。写真が端末の外に出ることはありません。';

  @override
  String get noDuplicatesTitle => '重複は見つかりませんでした';

  @override
  String get noDuplicatesBody => '前回のスキャンでは、重複写真も連続撮影の写真も見つかりませんでした。';

  @override
  String get limitedAccessBanner => '一部の写真のみ許可されています。数値とスキャン結果は不完全です。';

  @override
  String get limitedAccessAllowAll => 'すべて許可';

  @override
  String get resultsTitle => 'スキャン結果';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count グループから解放できます',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '読み取れない項目 $count 件をスキップしました',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚の写真を確認しました',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'グループを絞り込む';

  @override
  String get filterAll => 'すべて';

  @override
  String get filterExact => '100% 同一';

  @override
  String get filterBurst => '連続撮影';

  @override
  String get filterSimilar => '似ている写真';

  @override
  String groupTitleExact(String size) {
    return '100% 同一 · $size 解放';
  }

  @override
  String groupTitleBurst(String size) {
    return '連続撮影 · $size 解放';
  }

  @override
  String groupTitleSimilar(String size) {
    return '似ている写真 · $size 解放';
  }

  @override
  String get groupSelectLabel => '残す写真以外をすべて選択';

  @override
  String get thumbKeep => '残す';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '写真 $position、残す、未選択',
      'selected': '写真 $position、選択済み',
      'other': '写真 $position、未選択',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'さらに $count 枚を表示',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => '重複する写真は見つかりませんでした';

  @override
  String get resultsHomeButton => 'ホームに戻る';

  @override
  String get adLabel => '広告';

  @override
  String get resultsErrorBody => 'スキャン結果を読み込めませんでした。何も削除されていません。';

  @override
  String get resultsRescanButton => 'もう一度スキャン';

  @override
  String get resultsFilterEmptyExact => '100% 同一のグループはもうありません';

  @override
  String get resultsFilterEmptyBurst => '連続撮影のグループはもうありません';

  @override
  String get resultsFilterEmptyBody => 'ほかのグループは残っています。';

  @override
  String get resultsShowAll => 'すべて表示';

  @override
  String get resultsSimilarButton => 'ライブラリ内の似ている写真を探す';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を選択中',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => 'ライブラリ内の似ている写真を探す · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'ゴミ箱に入れても、完全に削除するまで $size の容量は空きません。';
  }

  @override
  String get similarTitle => '似ている写真';

  @override
  String get whatIfTrashButton => 'ゴミ箱へ移動 · 30日以内に元に戻せます';

  @override
  String similarSummary(String groups) {
    return '$groups。まだ何も選択されていません。';
  }

  @override
  String whatIfDeleteButton(String size) {
    return '完全に削除 · $size をすぐに解放';
  }

  @override
  String get similarEmptyTitle => '似ている写真は見つかりませんでした';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件をクリーンアップ',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => '結果に戻る';

  @override
  String get whatIfBarLabel => '選択した項目';

  @override
  String get whatIfClose => '閉じる';

  @override
  String get homeNoAccessTitle => '写真へのアクセスが許可されていません';

  @override
  String get homeNoAccessBody => '重複を見つけるにはアクセスを許可してください。写真が端末の外に出ることはありません。';

  @override
  String get homeNoAccessButton => '許可する';

  @override
  String get audioNotGrantedNote => '音声の許可がないため、この分は「アプリ、システム、その他」に含まれています。';

  @override
  String get viewProgressButton => '進行状況を見る';

  @override
  String otherSheetTitle(String size) {
    return 'アプリ、システム、その他 · $size';
  }

  @override
  String get otherSheetIntro => '使用中の容量から写真、動画、音声を除いた残りです。内容は次のとおりです。';

  @override
  String get otherSheetApps => 'アプリとそのデータ';

  @override
  String get otherSheetSystem => 'OS';

  @override
  String get otherSheetFiles => '書類とその他のファイル';

  @override
  String get otherSheetNoListing => 'KeepSift はこの部分の一覧を表示する許可を求めません。';

  @override
  String get otherSheetLimitedWarning => 'この部分には、アプリが見られない写真や音声がまだ含まれています。';

  @override
  String get otherSheetPhotosWarning => 'この部分には、アプリが見られない写真や動画がまだ含まれています。';

  @override
  String get otherSheetAudioWarning => 'この部分には、アプリが見られない音声がまだ含まれています。';

  @override
  String get otherSheetGotIt => 'わかりました';

  @override
  String compareTitle(int position, int total) {
    return '比較 · $position / $total';
  }

  @override
  String get compareTitleSingle => '写真';

  @override
  String get comparePrevious => '前の写真';

  @override
  String get compareNext => '次の写真';

  @override
  String get compareErrorTitle => '写真を開けません';

  @override
  String get compareErrorBody => 'ファイルが削除されたか、破損している可能性があります。';

  @override
  String get compareBack => '戻る';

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
      other: '写真$count枚',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => '写真グループ';

  @override
  String get groupKeepThis => 'この写真を残す';

  @override
  String groupSelectPhoto(int position) {
    return '写真$positionを選択';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '写真$positionを表示、残す',
      'other': '写真$positionを表示',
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
  String get groupEmptyTitle => 'このグループはもうありません';

  @override
  String get groupEmptyBody => '写真は別の場所で削除または変更されました。';

  @override
  String get groupEmptyButton => '結果に戻る';

  @override
  String get groupErrorTitle => 'このグループを読み込めません';

  @override
  String get groupErrorBody => '何も削除されていません。';

  @override
  String get compareKeepLower => '下の写真を残す';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件をゴミ箱に移動しました',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody => 'ゴミ箱を空にするか、最長 30 日たつまで、空き容量は増えません。';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done 件を移動、',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '残り $left 件',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件は移動できず、元の場所に残っています。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'すぐに解放';

  @override
  String get cleanupHeldInTrash => 'ゴミ箱で保持中';

  @override
  String get cleanupEmptyTrashButton => 'ゴミ箱を空にする';

  @override
  String get cleanupUndoButton => '元に戻す';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を再試行',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => '完了';

  @override
  String get cleanupTrashing => 'ゴミ箱に移動しています';

  @override
  String get cleanupTrashFailed => 'ゴミ箱に移動したものはありません。もう一度お試しください。';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を完全に削除しました',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$total中 $free が空いています。';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done 件を削除、',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '残り $left 件',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件は削除できず、元の場所に残っています。',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => '削除しています';

  @override
  String get cleanupDeleteFailed => '削除中に問題が発生しました。もう一度スキャンしてリストを更新してください。';

  @override
  String get cleanupRestoring => '復元しています';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を復元しました',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done 件を復元、',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left 件はゴミ箱に残っています',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed => '復元できませんでした。項目はゴミ箱に残っています。';

  @override
  String get trashHeldNote => 'ゴミ箱に残っていて、まだ容量を使っています。システムが最長 30 日後に完全に削除します。';

  @override
  String get historyTitle => 'クリーンアップ履歴';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '残り $days 日',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => '写真';

  @override
  String get trashItemVideo => '動画';

  @override
  String get trashEmptyTitle => 'ゴミ箱は空です';

  @override
  String get trashEmptyBody => 'ここに移動した項目は 30 日間復元できます。';

  @override
  String get trashErrorTitle => 'ゴミ箱を読み込めませんでした';

  @override
  String get trashErrorBody => '何も変更されていません。';

  @override
  String get trashNoAccessTitle => '写真と動画へのアクセスがオフです';

  @override
  String get trashNoAccessBody => 'アクセスを許可すると、ゴミ箱の中身と使用容量を確認できます。';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'サイズの大きい順に並べています。';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name を選択';
  }

  @override
  String get categoryEmptyPhotosTitle => '写真はまだありません';

  @override
  String get categoryEmptyPhotosBody => 'このスマートフォンの写真がここに表示されます。';

  @override
  String get categoryEmptyVideosTitle => '動画はまだありません';

  @override
  String get categoryEmptyVideosBody => 'このスマートフォンの動画がここに表示されます。';

  @override
  String get categoryErrorTitle => 'リストを読み込めませんでした';

  @override
  String get categoryErrorBody => 'しばらくしてからもう一度お試しください。';

  @override
  String get categoryMoreFailed => '続きを読み込めませんでした';

  @override
  String get categoryOpenFailed => 'このファイルを開けるアプリがありません。';

  @override
  String get categoryNoAccessBody => 'アクセスを許可すると、写真と動画をサイズ順に表示できます。';

  @override
  String get categoryAudioNoAccessTitle => '音声へのアクセスがオフです';

  @override
  String get categoryAudioNoAccessBody => 'この一覧にのみ使います。アプリのほかの機能はそのまま使えます。';

  @override
  String get categoryEmptyAudioTitle => '音声ファイルはまだありません';

  @override
  String get categoryEmptyAudioBody => 'このスマートフォンの音声ファイルがここに表示されます。';

  @override
  String get categoryItemAudio => '音声ファイル';

  @override
  String get trashSelectAll => 'すべて選択';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を選択中',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => '選択した項目';

  @override
  String get trashRestoreButton => '復元';

  @override
  String get trashActionsButton => '削除または復元';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件を完全に削除しました',
    );
    return '$_temp0 · $size を解放';
  }

  @override
  String get trashDeleteFailed => '削除できませんでした。リストを読み込み直しました。';

  @override
  String get historyFreedNote => '完全に削除して解放した容量です。ゴミ箱への移動は含みません。';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size を解放';
  }

  @override
  String get historyEmptyTitle => 'クリーンアップ履歴はまだありません';

  @override
  String get historyEmptyBody => '削除や復元をするたびにここへ記録されます。';

  @override
  String get historyErrorTitle => '履歴を読み込めませんでした';

  @override
  String get historyErrorBody => '写真には影響ありません。';

  @override
  String get settingsPolicyOffline => 'ネットワークに接続されていないため、プライバシーポリシーを開けません。';

  @override
  String get settingsAdChoices => '広告のプライバシー設定';

  @override
  String get settingsAdChoicesOffline => 'ネットワークに接続されていないため、広告のプライバシー設定を開けません。';

  @override
  String get languageTitle => '言語';

  @override
  String get languageSystem => 'システムのデフォルト';

  @override
  String get translationReportTitle => '翻訳の誤りを報告';

  @override
  String get translationReportSubject => 'KeepSift の翻訳の誤り';

  @override
  String translationReportBody(String language, String version) {
    return '画面:\n\n誤っている文言:\n\n正しい文言:\n\n---\nアプリの言語: $language\nアプリのバージョン: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => '1回限りの購入、サブスクリプションなし。';

  @override
  String get proColFeature => '機能';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => '含まれる';

  @override
  String get proFeatureAnalysis => '容量分析、What-if、理由';

  @override
  String get proFeatureDuplicates => '重複写真と連続撮影の写真';

  @override
  String get proFeatureSimilar => 'ライブラリ全体の似ている写真';

  @override
  String get proFeatureAds => '広告';

  @override
  String get proNotIncluded => '含まれません';

  @override
  String get proAdsFree => 'あり';

  @override
  String get proAdsPro => 'なし';

  @override
  String proBuyButton(String price) {
    return '1回限りの購入 · $price';
  }

  @override
  String get proPriceLoading => '価格を取得中…';

  @override
  String get proPriceError => '価格を取得できませんでした。ネットワーク接続を確認してください。';

  @override
  String get proPending => '購入は保留中です。Google Play の確認後に Pro が有効になります。';

  @override
  String get proNotFound => 'このアカウントに購入履歴が見つかりません。';

  @override
  String get proRestoreFailed => 'Google Play に接続できません。もう一度お試しください。';

  @override
  String get proBuyFailed => '購入を完了できませんでした。もう一度お試しください。';

  @override
  String get proSuccessTitle => 'KeepSift Pro が有効です';

  @override
  String get proSuccessBody => '広告はオフです。';

  @override
  String get proContinue => '続ける';

  @override
  String get proRestoreButton => '購入を復元';

  @override
  String get proClose => '閉じる';

  @override
  String get settingsProSubtitle => '広告なし、1回のみの購入';

  @override
  String get settingsProOwned => '有効です。広告なし。';

  @override
  String get settingsProPending => 'Google Play の確認待ち';

  @override
  String get proRestoredSnack => 'Pro を復元しました';

  @override
  String get settingsSensitivityTitle => '似ている写真の感度';

  @override
  String get settingsSensitivityBody => '厳しくするほど誤判定が減ります。';

  @override
  String get settingsSensitivityLabel => '感度';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => '写真を圧縮';

  @override
  String get compressLevelLabel => '圧縮レベル';

  @override
  String get compressLevelSafe => '安全';

  @override
  String get compressLevelBalanced => 'バランス';

  @override
  String get compressLevelMax => '最大';

  @override
  String get compressDescSafe => '各写真の解像度、日付、詳細情報を保ちます。';

  @override
  String get compressDescBalanced => 'サイズを適度に減らし、各写真の日付と詳細情報を保ちます。';

  @override
  String get compressDescMax =>
      '最も小さいファイルにし、各写真の日付と詳細情報を保ちます。細かい部分は柔らかくなることがあります。';

  @override
  String get compressFilterLabel => '圧縮の状態';

  @override
  String get compressFilterNot => '未圧縮';

  @override
  String get compressFilterDone => '圧縮済み';

  @override
  String get compressDoneNote => '圧縮済みの元の写真とそのコピーを含みます。再圧縮はできません。';

  @override
  String get compressBadge => '圧縮済み';

  @override
  String compressPhotoDone(int position) {
    return '写真 $position、圧縮済み';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → 約 $after';
  }

  @override
  String get compressKept => '元の写真はそのまま残ります。';

  @override
  String get compressPick => '写真を選ぶと見積もりが表示されます。';

  @override
  String get compressEstimating => '見積もりのため数枚を圧縮しています…';

  @override
  String get compressEstimateFailed => '節約できる容量を見積もれませんでした。';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚を圧縮',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => 'スキャン中です。終わってから圧縮できます。';

  @override
  String get compressNoLocation =>
      '写真内の位置情報の読み取りが許可されていないため、圧縮したコピーには撮影場所が残りません。';

  @override
  String get compressAllow => '許可';

  @override
  String get compressEmptyTitle => '圧縮する写真がありません';

  @override
  String get compressEmptyBody => '写真がすでに小さいか、アクセスが許可されていません。';

  @override
  String get compressAllDoneTitle => '圧縮する写真は残っていません';

  @override
  String get compressAllDoneBody => '圧縮した写真は「圧縮済み」にあります。';

  @override
  String get compressViewDone => '圧縮済みの写真を見る';

  @override
  String get compressErrorTitle => '写真を読み込めませんでした';

  @override
  String get compressErrorBody => 'ファイルは作成も削除もされていません。';

  @override
  String get compressBusy => 'スキャン中です。終わってからもう一度お試しください。';

  @override
  String get compressStartFailed => '圧縮を開始できませんでした。もう一度お試しください。';

  @override
  String get compressRunTitle => '圧縮中';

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
  String get compressProgressLabel => '圧縮の進捗';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '圧縮したコピーを $count 枚作成しました',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Pictures/KeepSift に保存しました。';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done 枚を圧縮、',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped 枚をスキップ',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚の写真を読み込めませんでした。',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚はすでに十分小さく、圧縮してもこれ以上減りません。',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚で停止しました',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 枚で空き容量がなくなりました',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '作成したコピー $count 枚はそのまま残ります。',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint => '元の写真をゴミ箱へ移動してから完全に削除すると、空き容量が増えます。';

  @override
  String get compressResultNoAccess => '写真へのアクセスが取り消されました。';

  @override
  String get compressResultFailed => '圧縮中に問題が発生しました。';

  @override
  String get compressResultOriginals => '元の写真（変更なし）';

  @override
  String get compressResultCopies => '新しいコピー';

  @override
  String compressResultExtra(String size) {
    return '現在 $size 多く使用しています。元の写真を完全に削除するまで、使用容量は減りません。';
  }

  @override
  String get compressTrashOriginalsButton => '元の写真をゴミ箱へ移動';

  @override
  String get compressKeepOriginalsButton => '元の写真を残す';

  @override
  String get compressCopiesGone => '圧縮したコピーが見つからないか変更されたため、元の写真は残ります。';

  @override
  String get compressNoSpaceTitle => 'コピーを保存する空き容量がありません';

  @override
  String get compressNoSpaceBody => '元の写真はそのままです。空き容量を増やしてから、もう一度お試しください。';

  @override
  String get compressFailedTitle => '写真を圧縮できませんでした';

  @override
  String get compressFailedBody => '元の写真はそのままです。コピーは作成されていません。';

  @override
  String get compressNoAccessBody => '写真へのアクセスが取り消されました。元の写真はそのままです。';

  @override
  String get compressAllSmallTitle => '写真はすでに十分小さいサイズです';

  @override
  String get compressAllSmallBody =>
      '圧縮しても容量が減らないため、コピーは作成されていません。元の写真はそのままです。';

  @override
  String get homeToolsTitle => 'ツール';

  @override
  String get proFeatureCompress => '写真を圧縮して容量を節約';
}
