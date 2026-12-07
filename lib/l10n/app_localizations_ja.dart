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
  String get scanErrorTitle => 'スキャンを停止しました';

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
  String get neverScannedTitle => 'まだスキャンしていません';

  @override
  String get neverScannedBody => 'スキャンして、重複写真や連写写真を見つけましょう。写真が端末の外に出ることはありません。';

  @override
  String get noDuplicatesTitle => '重複は見つかりませんでした';

  @override
  String get noDuplicatesBody => '前回のスキャンでは、重複写真も連写写真も見つかりませんでした。';

  @override
  String get limitedAccessBanner => '一部の写真のみ許可されています。数値とスキャン結果は不完全です。';

  @override
  String get limitedAccessAllowAll => 'すべて許可';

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
}
