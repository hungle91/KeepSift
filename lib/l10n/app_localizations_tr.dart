// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Tara';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navTrash => 'Çöp kutusu';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get reasonGroupExact => 'Bayt bayt aynı.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count benzer fotoğraf.',
      one: '$count benzer fotoğraf.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Saklanan fotoğraf favorilerde.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Saklanan fotoğraf $bucket içindeki orijinal.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Saklanan fotoğrafın çözünürlüğü en yüksek.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Saklanan fotoğraf en net olanı, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Saklanan fotoğraf en büyüğü, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Saklanan fotoğraf en eski kopya.';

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
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '$seconds saniye',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours saat',
      one: '$hours saat',
    );
    return '$_temp0 $_temp1 içinde çekildi.';
  }

  @override
  String storageFree(String size) {
    return '$size boş';
  }

  @override
  String storageUsed(String used, String total) {
    return '$total içinde $used kullanılıyor';
  }

  @override
  String get categoryImages => 'Fotoğraflar';

  @override
  String get categoryVideos => 'Videolar';

  @override
  String get categoryAudio => 'Ses';

  @override
  String get categoryOther => 'Uygulamalar, sistem ve diğer';

  @override
  String get categoryNoPermission => 'İzin verilmedi';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Fotoğraflar $images, videolar $videos, ses $audio, diğer $other, boş $free';
  }

  @override
  String get rulerAudioNotMeasured => 'ölçülmedi';

  @override
  String get storageErrorBanner =>
      'Depolama alanı okunamadı. Son değerler gösteriliyor.';

  @override
  String get storageErrorTitle => 'Depolama okunamadı';

  @override
  String get storageErrorBody =>
      'Telefon depolama alanı okunurken bir sorun oluştu. Tekrar deneyin.';

  @override
  String get retryButton => 'Tekrar dene';

  @override
  String get loadingLabel => 'Yükleniyor';

  @override
  String get scanTitle => 'Taranıyor';

  @override
  String get scanPreparing => 'Hazırlanıyor';

  @override
  String get scanStageIndexing => 'Kitaplık dizinleniyor';

  @override
  String get scanStageQuickHash => 'İçerik karşılaştırılıyor';

  @override
  String get scanStageFullHash => 'Aynı fotoğraflar doğrulanıyor';

  @override
  String get scanStageBurst => 'Seri çekimler aranıyor';

  @override
  String get scanBackgroundNotify =>
      'Bu ekrandan çıkabilirsiniz. Tarama devam eder ve bildirimde görünür.';

  @override
  String get scanBackground => 'Bu ekrandan çıkabilirsiniz. Tarama devam eder.';

  @override
  String get scanNotifyButton => 'İlerlemeyi bildirimde göster';

  @override
  String get scanCancelButton => 'İptal';

  @override
  String get scanNotificationTitle => 'Fotoğraflar taranıyor';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Tarama ilerlemesi';

  @override
  String get scanErrorTitle => 'Tarama durdu';

  @override
  String get scanNoAccessBody =>
      'Fotoğraf erişimi geri alındı. Hiçbir şey silinmedi.';

  @override
  String get scanFailedBody =>
      'Tarama sırasında bir hata oluştu. Hiçbir şey silinmedi.';

  @override
  String get scanGrantAccessButton => 'Erişime yeniden izin ver';

  @override
  String get scanProgressLabel => 'Tarama ilerlemesi';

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
  String get onboardingTitle => 'Telefonunuzun neden dolu olduğunu görün';

  @override
  String get onboardingPermissionTitle =>
      'Fotoğraf ve videolara erişim gerekli';

  @override
  String get onboardingPermissionBody =>
      'Alanı ölçmek ve kopyaları bulmak için.';

  @override
  String get onboardingPrivacyTitle => 'Fotoğraflar telefonunuzdan çıkmaz';

  @override
  String get onboardingPrivacyBody => 'Tüm analiz telefonda çalışır.';

  @override
  String get onboardingControlTitle =>
      'Neyin silineceğine siz karar verirsiniz';

  @override
  String get onboardingControlBody => 'Siz onaylamadan hiçbir şey silinmez.';

  @override
  String get onboardingAnalyticsTitle => 'Anonim veri gönder';

  @override
  String get onboardingAnalyticsBody =>
      'Kullanım sayıları ve hatalar, dosya adı veya fotoğraf yok.';

  @override
  String get onboardingPolicyLink => 'Gizlilik politikası';

  @override
  String get onboardingLater => 'Sonra';

  @override
  String get onboardingAllow => 'Fotoğraf ve videolara erişime izin ver';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yinelenen fotoğraf grubu · $size',
      one: '$count yinelenen fotoğraf grubu · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Son taramanın sonucu';

  @override
  String get neverScannedTitle => 'Henüz taranmadı';

  @override
  String get neverScannedBody =>
      'Yinelenen ve seri çekim fotoğrafları bulmak için tara. Fotoğraflar cihazından asla çıkmaz.';

  @override
  String get noDuplicatesTitle => 'Yinelenen bulunamadı';

  @override
  String get noDuplicatesBody =>
      'Son tarama yinelenen veya seri çekim fotoğraf bulmadı.';

  @override
  String get limitedAccessBanner =>
      'Yalnızca bazı fotoğraflara izin verdin. Sayılar ve tarama sonuçları eksik.';

  @override
  String get limitedAccessAllowAll => 'Tümüne izin ver';

  @override
  String get homeNoAccessTitle => 'Fotoğraflara erişim izni yok';

  @override
  String get homeNoAccessBody =>
      'Kopyaları bulmak için erişime izin verin. Fotoğraflar telefonunuzdan çıkmaz.';

  @override
  String get homeNoAccessButton => 'Erişime izin ver';

  @override
  String get audioNotGrantedNote =>
      'Ses izni verilmediği için bu bölüm “Uygulamalar, sistem ve diğer” içinde sayılıyor.';

  @override
  String get viewProgressButton => 'İlerlemeyi gör';
}
