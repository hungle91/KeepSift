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
  String get scanStageAnalyze => 'Her fotoğraf analiz ediliyor';

  @override
  String get scanStageCompare => 'Tüm kitaplık karşılaştırılıyor';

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
  String get compressNotificationTitle => 'Fotoğraflar sıkıştırılıyor';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Sıkıştırma ilerlemesi';

  @override
  String get compressCancelButton => 'İptal';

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
  String suggestionTrashTitle(String size) {
    return 'Çöp kutusunda $size var';
  }

  @override
  String get suggestionTrashBody =>
      'Kalıcı olarak silinene kadar yer kaplamaya devam eder';

  @override
  String get neverScannedTitle => 'Henüz taranmadı';

  @override
  String get neverScannedBody =>
      'Yinelenen ve seri çekim fotoğrafları bulmak için tarayın. Fotoğraflar cihazınızdan asla çıkmaz.';

  @override
  String get noDuplicatesTitle => 'Yinelenen fotoğraf bulunamadı';

  @override
  String get noDuplicatesBody =>
      'Son tarama yinelenen veya seri çekim fotoğraf bulmadı.';

  @override
  String get limitedAccessBanner =>
      'Yalnızca bazı fotoğraflara izin verdiniz. Sayılar ve tarama sonuçları eksik.';

  @override
  String get limitedAccessAllowAll => 'Tümüne izin ver';

  @override
  String get resultsTitle => 'Tarama sonuçları';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruptan boşaltılabilir',
      one: '$count gruptan boşaltılabilir',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count okunamayan öğe atlandı',
      one: '$count okunamayan öğe atlandı',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğrafa bakıldı',
      one: '$count fotoğrafa bakıldı',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Grupları filtrele';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterExact => '%100 aynı';

  @override
  String get filterBurst => 'Seri çekimler';

  @override
  String get filterSimilar => 'Benzer';

  @override
  String groupTitleExact(String size) {
    return '%100 aynı · $size boşaltır';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Seri çekim · $size boşaltır';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Benzer · $size boşaltır';
  }

  @override
  String get groupSelectLabel => 'Saklanan hariç tüm fotoğrafları seç';

  @override
  String get thumbKeep => 'Sakla';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Fotoğraf $position, saklanacak, seçili değil',
      'selected': 'Fotoğraf $position, seçili',
      'other': 'Fotoğraf $position, seçili değil',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf daha göster',
      one: '$count fotoğraf daha göster',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Yinelenen fotoğraf bulunamadı';

  @override
  String get resultsHomeButton => 'Ana sayfaya dön';

  @override
  String get adLabel => 'Reklam';

  @override
  String get resultsErrorBody =>
      'Tarama sonucu okunamadı. Hiçbir şey silinmedi.';

  @override
  String get resultsRescanButton => 'Yeniden tara';

  @override
  String get resultsFilterEmptyExact => 'Birebir aynı fotoğraf grubu kalmadı';

  @override
  String get resultsFilterEmptyBurst => 'Seri çekim grubu kalmadı';

  @override
  String get resultsFilterEmptyBody => 'Diğer gruplar hâlâ duruyor.';

  @override
  String get resultsShowAll => 'Tümünü göster';

  @override
  String get resultsSimilarButton => 'Kitaplıkta benzer fotoğrafları bul';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe seçildi',
      one: '$count öğe seçildi',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Kitaplıkta benzer fotoğrafları bul · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Çöp kutusunda $size, siz kalıcı olarak silene kadar yer kaplamaya devam eder.';
  }

  @override
  String get similarTitle => 'Benzer fotoğraflar';

  @override
  String get whatIfTrashButton => 'Çöp kutusuna taşı · 30 gün içinde geri al';

  @override
  String similarSummary(String groups) {
    return '$groups. Henüz hiçbir şey seçilmedi.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Kalıcı olarak sil · hemen $size boşalt';
  }

  @override
  String get similarEmptyTitle => 'Benzer fotoğraf bulunamadı';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğeyi temizle',
      one: '$count öğeyi temizle',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Sonuçlara dön';

  @override
  String get whatIfBarLabel => 'Seçilen öğeler';

  @override
  String get whatIfClose => 'Kapat';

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

  @override
  String otherSheetTitle(String size) {
    return 'Uygulamalar, sistem ve diğer · $size';
  }

  @override
  String get otherSheetIntro =>
      'Fotoğraflar, videolar ve ses düşüldükten sonra kalan kullanılan alan. Şunları içerir:';

  @override
  String get otherSheetApps => 'Uygulamalar ve verileri';

  @override
  String get otherSheetSystem => 'İşletim sistemi';

  @override
  String get otherSheetFiles => 'Belgeler ve diğer dosyalar';

  @override
  String get otherSheetNoListing =>
      'KeepSift bu bölümü listelemek için izin istemez.';

  @override
  String get otherSheetLimitedWarning =>
      'Bu bölüm, uygulamanın görmesine izin verilmeyen fotoğraf ve sesleri hâlâ içeriyor.';

  @override
  String get otherSheetPhotosWarning =>
      'Bu bölüm, uygulamanın görmesine izin verilmeyen fotoğraf ve videoları hâlâ içeriyor.';

  @override
  String get otherSheetAudioWarning =>
      'Bu bölüm, uygulamanın görmesine izin verilmeyen sesleri hâlâ içeriyor.';

  @override
  String get otherSheetGotIt => 'Anladım';

  @override
  String compareTitle(int position, int total) {
    return 'Karşılaştır · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Fotoğraf';

  @override
  String get comparePrevious => 'Önceki fotoğraf';

  @override
  String get compareNext => 'Sonraki fotoğraf';

  @override
  String get compareErrorTitle => 'Fotoğraf açılamadı';

  @override
  String get compareErrorBody => 'Dosya silinmiş veya bozulmuş olabilir.';

  @override
  String get compareBack => 'Geri';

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
      other: '$count fotoğraf',
      one: '$count fotoğraf',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Fotoğraf grubu';

  @override
  String get groupKeepThis => 'Bu fotoğrafı sakla';

  @override
  String groupSelectPhoto(int position) {
    return '$position. fotoğrafı seç';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '$position. fotoğrafı göster, saklanan',
      'other': '$position. fotoğrafı göster',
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
  String get groupEmptyTitle => 'Bu grup artık yok';

  @override
  String get groupEmptyBody =>
      'Fotoğraflar başka yerde silinmiş veya değiştirilmiş.';

  @override
  String get groupEmptyButton => 'Sonuçlara dön';

  @override
  String get groupErrorTitle => 'Bu grup okunamadı';

  @override
  String get groupErrorBody => 'Hiçbir şey silinmedi.';

  @override
  String get compareKeepLower => 'Bunun yerine alttaki fotoğrafı sakla';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe çöp kutusuna taşındı',
      one: '$count öğe çöp kutusuna taşındı',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Çöp kutusunu boşaltana ya da en fazla 30 gün geçene kadar yer açılmaz.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done öğe taşındı, ',
      one: '$done öğe taşındı, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left öğe kaldı',
      one: '$left öğe kaldı',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe taşınamadı ve hâlâ eski yerinde.',
      one: '$count öğe taşınamadı ve hâlâ eski yerinde.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Hemen boşaltılan';

  @override
  String get cleanupHeldInTrash => 'Çöp kutusunda tutulan';

  @override
  String get cleanupEmptyTrashButton => 'Çöp kutusunu boşalt';

  @override
  String get cleanupUndoButton => 'Geri al';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğeyi tekrar dene',
      one: '$count öğeyi tekrar dene',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Bitti';

  @override
  String get cleanupTrashing => 'Çöp kutusuna taşınıyor';

  @override
  String get cleanupTrashFailed =>
      'Çöp kutusuna hiçbir şey taşınmadı. Tekrar deneyin.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kalıcı olarak silindi',
      one: '$count öğe kalıcı olarak silindi',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$total içinde $free boş.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done öğe silindi, ',
      one: '$done öğe silindi, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left öğe kaldı',
      one: '$left öğe kaldı',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe silinemedi ve hâlâ eski yerinde.',
      one: '$count öğe silinemedi ve hâlâ eski yerinde.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Siliniyor';

  @override
  String get cleanupDeleteFailed =>
      'Silinirken bir sorun oluştu. Listeyi güncellemek için yeniden tarayın.';

  @override
  String get cleanupRestoring => 'Geri yükleniyor';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe geri yüklendi',
      one: '$count öğe geri yüklendi',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done öğe geri yüklendi, ',
      one: '$done öğe geri yüklendi, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left öğe hâlâ çöp kutusunda',
      one: '$left öğe hâlâ çöp kutusunda',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Geri yüklenemedi. Öğeler hâlâ çöp kutusunda.';

  @override
  String get trashHeldNote =>
      'çöp kutusunda, hâlâ yer kaplıyor. Sistem en geç 30 gün sonra kalıcı olarak siler.';

  @override
  String get historyTitle => 'Temizlik geçmişi';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '$days gün kaldı',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Fotoğraf';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'Çöp kutusu boş';

  @override
  String get trashEmptyBody =>
      'Buraya taşıdığınız öğeleri 30 gün boyunca geri yükleyebilirsiniz.';

  @override
  String get trashErrorTitle => 'Çöp kutusu okunamadı';

  @override
  String get trashErrorBody => 'Hiçbir şey değişmedi.';

  @override
  String get trashNoAccessTitle => 'Fotoğraf ve video erişimi kapalı';

  @override
  String get trashNoAccessBody =>
      'Çöp kutusunda ne olduğunu ve ne kadar yer kapladığını görmek için erişime izin verin.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Boyuta göre sıralı, en büyük önce.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name öğesini seç';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Henüz fotoğraf yok';

  @override
  String get categoryEmptyPhotosBody =>
      'Bu telefondaki fotoğraflar burada görünür.';

  @override
  String get categoryEmptyVideosTitle => 'Henüz video yok';

  @override
  String get categoryEmptyVideosBody =>
      'Bu telefondaki videolar burada görünür.';

  @override
  String get categoryErrorTitle => 'Liste okunamadı';

  @override
  String get categoryErrorBody => 'Birazdan tekrar deneyin.';

  @override
  String get categoryMoreFailed => 'Daha fazlası yüklenemedi';

  @override
  String get categoryOpenFailed => 'Hiçbir uygulama bu dosyayı açamıyor.';

  @override
  String get categoryNoAccessBody =>
      'Fotoğraf ve videolarınızı boyuta göre listelemek için erişime izin verin.';

  @override
  String get categoryAudioNoAccessTitle => 'Ses erişimi kapalı';

  @override
  String get categoryAudioNoAccessBody =>
      'Yalnızca bu liste için. Uygulamanın geri kalanı her zamanki gibi çalışır.';

  @override
  String get categoryEmptyAudioTitle => 'Henüz ses dosyası yok';

  @override
  String get categoryEmptyAudioBody =>
      'Bu telefondaki ses dosyaları burada görünür.';

  @override
  String get categoryItemAudio => 'Ses dosyası';

  @override
  String get trashSelectAll => 'Tümünü seç';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe seçildi',
      one: '$count öğe seçildi',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Seçilen öğeler';

  @override
  String get trashRestoreButton => 'Geri yükle';

  @override
  String get trashActionsButton => 'Sil veya geri yükle';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe kalıcı olarak silindi',
      one: '$count öğe kalıcı olarak silindi',
    );
    return '$_temp0 · $size boşaltıldı';
  }

  @override
  String get trashDeleteFailed => 'Silinemedi. Liste yeniden okundu.';

  @override
  String get historyFreedNote =>
      'kalıcı silmeyle boşaltıldı. Çöp kutusuna taşıma sayılmaz.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size boşaltıldı';
  }

  @override
  String get historyEmptyTitle => 'Henüz temizlik yok';

  @override
  String get historyEmptyBody =>
      'Her silme veya geri yükleme burada kaydedilir.';

  @override
  String get historyErrorTitle => 'Geçmiş okunamadı';

  @override
  String get historyErrorBody => 'Fotoğraflarınıza dokunulmadı.';

  @override
  String get settingsPolicyOffline =>
      'Ağ yok, bu yüzden gizlilik politikası henüz açılamıyor.';

  @override
  String get settingsAdChoices => 'Reklam gizliliği seçenekleri';

  @override
  String get settingsAdChoicesOffline =>
      'Ağ yok, bu yüzden reklam gizliliği seçenekleri henüz açılamıyor.';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languageSystem => 'Sistem varsayılanı';

  @override
  String get translationReportTitle => 'Çeviri hatası bildir';

  @override
  String get translationReportSubject => 'KeepSift çeviri hatası';

  @override
  String translationReportBody(String language, String version) {
    return 'Ekran:\n\nHatalı metin:\n\nDaha iyi metin:\n\n---\nUygulama dili: $language\nUygulama sürümü: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Tek seferlik satın alma, abonelik yok.';

  @override
  String get proColFeature => 'Özellik';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Dahil';

  @override
  String get proFeatureAnalysis => 'Depolama analizi, What-if, nedenler';

  @override
  String get proFeatureDuplicates => 'Yinelenen ve seri çekim fotoğraflar';

  @override
  String get proFeatureSimilar => 'Tüm kitaplıktaki benzer fotoğraflar';

  @override
  String get proFeatureAds => 'Reklamlar';

  @override
  String get proNotIncluded => 'Dahil değil';

  @override
  String get proAdsFree => 'Var';

  @override
  String get proAdsPro => 'Yok';

  @override
  String proBuyButton(String price) {
    return 'Bir kez satın al · $price';
  }

  @override
  String get proPriceLoading => 'Fiyat alınıyor…';

  @override
  String get proPriceError => 'Fiyat alınamadı. Ağ bağlantınızı kontrol edin.';

  @override
  String get proPending =>
      'Satın alma beklemede. Pro, Google Play onaylayınca açılır.';

  @override
  String get proNotFound => 'Bu hesapta satın alma bulunamadı.';

  @override
  String get proRestoreFailed => 'Google Play’e ulaşılamadı. Tekrar deneyin.';

  @override
  String get proBuyFailed => 'Satın alma tamamlanamadı. Tekrar deneyin.';

  @override
  String get proSuccessTitle => 'KeepSift Pro açık';

  @override
  String get proSuccessBody => 'Reklamlar kapalı.';

  @override
  String get proContinue => 'Devam';

  @override
  String get proRestoreButton => 'Satın almayı geri yükle';

  @override
  String get proClose => 'Kapat';

  @override
  String get settingsProSubtitle => 'Reklamsız, tek seferlik satın alma';

  @override
  String get settingsProOwned => 'Kilidi açıldı. Reklam yok.';

  @override
  String get settingsProPending => 'Google Play onayı bekleniyor';

  @override
  String get proRestoredSnack => 'Pro geri yüklendi';

  @override
  String get settingsSensitivityTitle => 'Benzer fotoğraf hassasiyeti';

  @override
  String get settingsSensitivityBody => 'Sıkı olursa hata azalır.';

  @override
  String get settingsSensitivityLabel => 'Hassasiyet';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Fotoğrafları sıkıştır';

  @override
  String get compressLevelLabel => 'Sıkıştırma düzeyi';

  @override
  String get compressLevelSafe => 'Güvenli';

  @override
  String get compressLevelBalanced => 'Dengeli';

  @override
  String get compressLevelMax => 'En yüksek';

  @override
  String get compressDescSafe =>
      'Her fotoğrafın tam çözünürlüğünü, tarihini ve ayrıntılarını korur.';

  @override
  String get compressDescBalanced =>
      'Boyutu ölçülü azaltır; her fotoğrafın tarihini ve ayrıntılarını korur.';

  @override
  String get compressDescMax =>
      'En küçük dosyaları üretir; her fotoğrafın tarihini ve ayrıntılarını korur. İnce ayrıntılar yumuşayabilir.';

  @override
  String get compressFilterLabel => 'Sıkıştırma durumu';

  @override
  String get compressFilterNot => 'Sıkıştırılmamış';

  @override
  String get compressFilterDone => 'Sıkıştırılmış';

  @override
  String get compressDoneNote =>
      'Sıkıştırılmış orijinalleri ve kopyalarını içerir. Yeniden sıkıştırılamazlar.';

  @override
  String get compressBadge => 'Sıkıştırıldı';

  @override
  String compressPhotoDone(int position) {
    return 'Fotoğraf $position, sıkıştırıldı';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → yaklaşık $after';
  }

  @override
  String get compressKept => 'Orijinal fotoğraflarına dokunulmaz.';

  @override
  String get compressPick => 'Tahmini görmek için fotoğraf seç.';

  @override
  String get compressEstimating =>
      'Tahmin için birkaç fotoğraf sıkıştırılıyor…';

  @override
  String get compressEstimateFailed => 'Kazanç tahmin edilemedi.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğrafı sıkıştır',
      one: '$count fotoğrafı sıkıştır',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Bir tarama sürüyor. Bittiğinde sıkıştırabilirsin.';

  @override
  String get compressNoLocation =>
      'Sıkıştırılmış kopyalar fotoğrafın çekildiği yeri korumayacak, çünkü fotoğraflardaki konumun okunmasına izin verilmedi.';

  @override
  String get compressAllow => 'İzin ver';

  @override
  String get compressEmptyTitle => 'Sıkıştırılacak fotoğraf yok';

  @override
  String get compressEmptyBody =>
      'Fotoğrafların zaten küçük ya da erişime izin verilmedi.';

  @override
  String get compressAllDoneTitle => 'Sıkıştırılacak fotoğraf kalmadı';

  @override
  String get compressAllDoneBody =>
      'Sıkıştırılmış fotoğraflar Sıkıştırılmış bölümünde.';

  @override
  String get compressViewDone => 'Sıkıştırılmış fotoğrafları gör';

  @override
  String get compressErrorTitle => 'Fotoğrafların okunamadı';

  @override
  String get compressErrorBody => 'Hiçbir dosya oluşturulmadı veya silinmedi.';

  @override
  String get compressBusy => 'Bir tarama sürüyor. Bittiğinde tekrar dene.';

  @override
  String get compressStartFailed => 'Sıkıştırma başlatılamadı. Tekrar dene.';

  @override
  String get compressRunTitle => 'Sıkıştırılıyor';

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
  String get compressPreparing => 'Hazırlanıyor';

  @override
  String get compressProgressLabel => 'Sıkıştırma ilerlemesi';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sıkıştırılmış kopya oluşturuldu',
      one: '$count sıkıştırılmış kopya oluşturuldu',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Pictures/KeepSift klasörüne kaydedildi.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done fotoğraf sıkıştırıldı, ',
      one: '$done fotoğraf sıkıştırıldı, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped fotoğraf atlandı',
      one: '$skipped fotoğraf atlandı',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraf okunamadı.',
      one: '$count fotoğraf okunamadı.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fotoğraf zaten yeterince küçük; sıkıştırmak daha fazla yer kazandırmaz.',
      one:
          '$count fotoğraf zaten yeterince küçük; sıkıştırmak daha fazla yer kazandırmaz.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraftan sonra durduruldu',
      one: '$count fotoğraftan sonra durduruldu',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotoğraftan sonra yer kalmadı',
      one: '$count fotoğraftan sonra yer kalmadı',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oluşturulan $count kopya saklanıyor.',
      one: 'Oluşturulan kopya saklanıyor.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Orijinalleri çöp kutusuna taşı, ardından yer açmak için kalıcı olarak sil.';

  @override
  String get compressResultNoAccess => 'Fotoğraf erişimi geri alındı.';

  @override
  String get compressResultFailed => 'Sıkıştırma sırasında bir sorun oluştu.';

  @override
  String get compressResultOriginals => 'Orijinaller, değişmedi';

  @override
  String get compressResultCopies => 'Yeni kopyalar';

  @override
  String compressResultExtra(String size) {
    return 'Telefonun artık $size fazla yer kullanıyor. Kullanılan alan ancak orijinaller kalıcı olarak silinince azalır.';
  }

  @override
  String get compressTrashOriginalsButton => 'Orijinalleri çöp kutusuna taşı';

  @override
  String get compressKeepOriginalsButton => 'Orijinalleri sakla';

  @override
  String get compressCopiesGone =>
      'Sıkıştırılmış kopyalar yok veya değişmiş, bu yüzden orijinaller kalıyor.';

  @override
  String get compressNoSpaceTitle => 'Kopyalar için yeterli yer yok';

  @override
  String get compressNoSpaceBody =>
      'Orijinallerine dokunulmadı. Biraz yer aç ve tekrar dene.';

  @override
  String get compressFailedTitle => 'Fotoğraflar sıkıştırılamadı';

  @override
  String get compressFailedBody =>
      'Orijinallerine dokunulmadı. Hiç kopya oluşturulmadı.';

  @override
  String get compressNoAccessBody =>
      'Fotoğraf erişimi geri alındı. Orijinallerine dokunulmadı.';

  @override
  String get compressAllSmallTitle => 'Fotoğraflar zaten yeterince küçük';

  @override
  String get compressAllSmallBody =>
      'Sıkıştırmak yer kazandırmayacağı için kopya oluşturulmadı. Orijinallerine dokunulmadı.';

  @override
  String get homeToolsTitle => 'Araçlar';

  @override
  String get proFeatureCompress => 'Yer kazanmak için fotoğrafları sıkıştır';
}
