// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Imbas';

  @override
  String get navHome => 'Utama';

  @override
  String get navTrash => 'Sampah';

  @override
  String get navSettings => 'Tetapan';

  @override
  String get reasonGroupExact => 'Sama hingga setiap bait.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto hampir serupa.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Foto yang disimpan ialah kegemaran.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Foto yang disimpan ialah foto asal dalam $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Foto yang disimpan mempunyai resolusi tertinggi.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Foto yang disimpan paling tajam, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Foto yang disimpan paling besar, $size.';
  }

  @override
  String get reasonKeepEarliest =>
      'Foto yang disimpan ialah salinan paling lama.';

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
      other: '$seconds saat',
    );
    return '$count foto diambil dalam $_temp0.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minit',
    );
    return '$count foto diambil dalam $_temp0.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours jam',
    );
    return '$count foto diambil dalam $_temp0.';
  }

  @override
  String storageFree(String size) {
    return '$size kosong';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used digunakan daripada $total';
  }

  @override
  String get categoryImages => 'Foto';

  @override
  String get categoryVideos => 'Video';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Aplikasi, sistem dan lain-lain';

  @override
  String get categoryNoPermission => 'Belum dibenarkan';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Foto $images, video $videos, audio $audio, lain-lain $other, kosong $free';
  }

  @override
  String get rulerAudioNotMeasured => 'belum diukur';

  @override
  String get storageErrorBanner =>
      'Storan tidak dapat dibaca. Menunjukkan angka terakhir.';

  @override
  String get storageErrorTitle => 'Storan tidak dapat dibaca';

  @override
  String get storageErrorBody =>
      'Ralat berlaku semasa membaca storan telefon. Cuba lagi.';

  @override
  String get retryButton => 'Cuba lagi';

  @override
  String get loadingLabel => 'Memuatkan';

  @override
  String get scanTitle => 'Mengimbas';

  @override
  String get scanPreparing => 'Sedang bersedia';

  @override
  String get scanStageIndexing => 'Mengindeks pustaka';

  @override
  String get scanStageQuickHash => 'Membandingkan kandungan';

  @override
  String get scanStageFullHash => 'Mengesahkan foto yang sama';

  @override
  String get scanStageBurst => 'Mencari foto berturutan';

  @override
  String get scanStageAnalyze => 'Menganalisis setiap foto';

  @override
  String get scanStageCompare => 'Membandingkan seluruh pustaka';

  @override
  String get scanBackgroundNotify =>
      'Anda boleh meninggalkan skrin ini. Imbasan terus berjalan dan ada dalam pemberitahuan.';

  @override
  String get scanBackground =>
      'Anda boleh meninggalkan skrin ini. Imbasan terus berjalan.';

  @override
  String get scanNotifyButton => 'Tunjukkan kemajuan dalam pemberitahuan';

  @override
  String get scanCancelButton => 'Batal';

  @override
  String get scanNotificationTitle => 'Mengimbas foto';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Kemajuan imbasan';

  @override
  String get compressNotificationTitle => 'Memampatkan foto';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Kemajuan pemampatan';

  @override
  String get compressCancelButton => 'Batal';

  @override
  String get scanErrorTitle => 'Imbasan dihentikan';

  @override
  String get scanNoAccessBody =>
      'Akses foto telah ditarik balik. Tiada apa yang dipadam.';

  @override
  String get scanFailedBody =>
      'Ralat berlaku semasa mengimbas. Tiada apa yang dipadam.';

  @override
  String get scanGrantAccessButton => 'Benarkan akses semula';

  @override
  String get scanProgressLabel => 'Kemajuan imbasan';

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
  String get onboardingTitle => 'Lihat mengapa telefon anda penuh';

  @override
  String get onboardingPermissionTitle => 'Memerlukan akses ke foto dan video';

  @override
  String get onboardingPermissionBody =>
      'Untuk mengukur ruang dan mencari pendua.';

  @override
  String get onboardingPrivacyTitle => 'Foto tidak pernah keluar dari telefon';

  @override
  String get onboardingPrivacyBody => 'Semua analisis berjalan pada telefon.';

  @override
  String get onboardingControlTitle => 'Anda yang menentukan apa yang dipadam';

  @override
  String get onboardingControlBody =>
      'Tiada apa dipadam sebelum anda mengesahkan.';

  @override
  String get onboardingAnalyticsTitle => 'Hantar data tanpa nama';

  @override
  String get onboardingAnalyticsBody =>
      'Bilangan penggunaan dan ralat, tanpa nama fail atau foto.';

  @override
  String get onboardingPolicyLink => 'Dasar privasi';

  @override
  String get onboardingLater => 'Nanti';

  @override
  String get onboardingAllow => 'Benarkan akses ke foto dan video';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kumpulan foto pendua · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Hasil imbasan terakhir';

  @override
  String suggestionTrashTitle(String size) {
    return '$size ditahan dalam sampah';
  }

  @override
  String get suggestionTrashBody =>
      'Masih memakan ruang sehingga dipadam kekal';

  @override
  String get neverScannedTitle => 'Belum pernah diimbas';

  @override
  String get neverScannedBody =>
      'Imbas untuk mencari foto pendua dan foto berturutan. Foto tidak pernah meninggalkan peranti anda.';

  @override
  String get noDuplicatesTitle => 'Tiada pendua ditemui';

  @override
  String get noDuplicatesBody =>
      'Imbasan terakhir tidak menemui foto pendua atau berturutan.';

  @override
  String get limitedAccessBanner =>
      'Anda hanya membenarkan sebahagian foto. Angka dan hasil imbasan tidak lengkap.';

  @override
  String get limitedAccessAllowAll => 'Benarkan semua';

  @override
  String get resultsTitle => 'Hasil imbasan';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'boleh dibebaskan daripada $count kumpulan',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak terbaca dilangkau',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto diperiksa',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Tapis kumpulan';

  @override
  String get filterAll => 'Semua';

  @override
  String get filterExact => '100% serupa';

  @override
  String get filterBurst => 'Foto berturutan';

  @override
  String get filterSimilar => 'Hampir serupa';

  @override
  String groupTitleExact(String size) {
    return '100% serupa · membebaskan $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Berturutan · membebaskan $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Hampir serupa · membebaskan $size';
  }

  @override
  String get groupSelectLabel => 'Pilih semua foto kecuali yang disimpan';

  @override
  String get thumbKeep => 'Simpan';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, disimpan, tidak dipilih',
      'selected': 'Foto $position, dipilih',
      'other': 'Foto $position, tidak dipilih',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tunjuk $count foto lagi',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Tiada foto pendua ditemui';

  @override
  String get resultsHomeButton => 'Kembali ke Utama';

  @override
  String get adLabel => 'Iklan';

  @override
  String get resultsErrorBody =>
      'Hasil imbasan tidak dapat dibaca. Tiada apa yang dipadam.';

  @override
  String get resultsRescanButton => 'Imbas semula';

  @override
  String get resultsFilterEmptyExact => 'Tiada kumpulan serupa lagi';

  @override
  String get resultsFilterEmptyBurst => 'Tiada kumpulan foto berturutan lagi';

  @override
  String get resultsFilterEmptyBody => 'Kumpulan lain masih ada.';

  @override
  String get resultsShowAll => 'Tunjuk semua';

  @override
  String get resultsSimilarButton => 'Cari foto hampir serupa dalam pustaka';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipilih',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Cari foto hampir serupa dalam pustaka · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Dalam sampah, $size masih menggunakan ruang sehingga anda memadamnya secara kekal.';
  }

  @override
  String get similarTitle => 'Foto hampir serupa';

  @override
  String get whatIfTrashButton => 'Alih ke sampah · buat asal dalam 30 hari';

  @override
  String similarSummary(String groups) {
    return '$groups. Belum ada yang dipilih.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Padam kekal · bebaskan $size sekarang';
  }

  @override
  String get similarEmptyTitle => 'Tiada foto hampir serupa ditemui';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bersihkan $count item',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Kembali ke hasil';

  @override
  String get whatIfBarLabel => 'Item dipilih';

  @override
  String get whatIfClose => 'Tutup';

  @override
  String get homeNoAccessTitle => 'Tiada kebenaran melihat foto';

  @override
  String get homeNoAccessBody =>
      'Benarkan akses untuk mencari pendua. Foto tidak pernah keluar dari telefon.';

  @override
  String get homeNoAccessButton => 'Beri kebenaran';

  @override
  String get audioNotGrantedNote =>
      'Kebenaran audio belum diberi, jadi bahagian ini dikira dalam “Aplikasi, sistem dan lain-lain”.';

  @override
  String get viewProgressButton => 'Lihat kemajuan';

  @override
  String otherSheetTitle(String size) {
    return 'Aplikasi, sistem dan lain-lain · $size';
  }

  @override
  String get otherSheetIntro =>
      'Baki ruang yang digunakan selepas foto, video dan audio ditolak. Termasuk:';

  @override
  String get otherSheetApps => 'Apl dan datanya';

  @override
  String get otherSheetSystem => 'Sistem pengendalian';

  @override
  String get otherSheetFiles => 'Dokumen dan fail lain';

  @override
  String get otherSheetNoListing =>
      'KeepSift tidak meminta kebenaran untuk menyenaraikan bahagian ini.';

  @override
  String get otherSheetLimitedWarning =>
      'Bahagian ini masih termasuk foto dan audio yang tidak dibenarkan untuk dilihat oleh apl.';

  @override
  String get otherSheetPhotosWarning =>
      'Bahagian ini masih termasuk foto dan video yang tidak dibenarkan untuk dilihat oleh apl.';

  @override
  String get otherSheetAudioWarning =>
      'Bahagian ini masih termasuk audio yang tidak dibenarkan untuk dilihat oleh apl.';

  @override
  String get otherSheetGotIt => 'Faham';

  @override
  String compareTitle(int position, int total) {
    return 'Banding · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Foto sebelumnya';

  @override
  String get compareNext => 'Foto seterusnya';

  @override
  String get compareErrorTitle => 'Tidak dapat membuka foto';

  @override
  String get compareErrorBody => 'Fail mungkin telah dipadam atau rosak.';

  @override
  String get compareBack => 'Kembali';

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
      other: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Kumpulan foto';

  @override
  String get groupKeepThis => 'Simpan foto ini';

  @override
  String groupSelectPhoto(int position) {
    return 'Pilih foto $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Lihat foto $position, disimpan',
      'other': 'Lihat foto $position',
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
  String get groupEmptyTitle => 'Kumpulan ini sudah tiada';

  @override
  String get groupEmptyBody => 'Foto telah dipadam atau diubah di tempat lain.';

  @override
  String get groupEmptyButton => 'Kembali ke hasil';

  @override
  String get groupErrorTitle => 'Kumpulan ini tidak dapat dibaca';

  @override
  String get groupErrorBody => 'Tiada apa yang dipadam.';

  @override
  String get compareKeepLower => 'Simpan foto bawah sebagai ganti';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dialihkan ke sampah',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Tiada ruang dibebaskan sehingga anda mengosongkan sampah, atau selewat-lewatnya selepas 30 hari.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done item dialihkan, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'tinggal $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak dapat dialihkan dan masih di tempat asal.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Dibebaskan serta-merta';

  @override
  String get cleanupHeldInTrash => 'Ditahan dalam sampah';

  @override
  String get cleanupEmptyTrashButton => 'Kosongkan sampah';

  @override
  String get cleanupUndoButton => 'Buat asal';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cuba lagi $count item',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Selesai';

  @override
  String get cleanupTrashing => 'Mengalihkan ke sampah';

  @override
  String get cleanupTrashFailed =>
      'Tiada apa yang dialihkan ke sampah. Cuba lagi.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipadamkan secara kekal',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free kosong daripada $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done item dipadamkan, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'tinggal $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak dapat dipadamkan dan masih di tempat asal.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Memadamkan';

  @override
  String get cleanupDeleteFailed =>
      'Berlaku masalah semasa memadam. Imbas semula untuk mengemas kini senarai.';

  @override
  String get cleanupRestoring => 'Memulihkan';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipulihkan',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done item dipulihkan, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left masih dalam sampah',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Tidak dapat memulihkan. Item masih dalam sampah.';

  @override
  String get trashHeldNote =>
      'ditahan dalam sampah, masih menggunakan ruang. Sistem memadamnya secara kekal selepas paling lama 30 hari.';

  @override
  String get historyTitle => 'Sejarah pembersihan';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'tinggal $days hari',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'Sampah kosong';

  @override
  String get trashEmptyBody =>
      'Item yang anda alihkan ke sini boleh dipulihkan selama 30 hari.';

  @override
  String get trashErrorTitle => 'Tidak dapat membaca sampah';

  @override
  String get trashErrorBody => 'Tiada apa yang berubah.';

  @override
  String get trashNoAccessTitle => 'Akses foto dan video dimatikan';

  @override
  String get trashNoAccessBody =>
      'Benarkan akses untuk melihat isi sampah dan ruang yang digunakannya.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Disusun mengikut saiz, terbesar dahulu.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Pilih $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Belum ada foto';

  @override
  String get categoryEmptyPhotosBody =>
      'Foto pada telefon ini akan muncul di sini.';

  @override
  String get categoryEmptyVideosTitle => 'Belum ada video';

  @override
  String get categoryEmptyVideosBody =>
      'Video pada telefon ini akan muncul di sini.';

  @override
  String get categoryErrorTitle => 'Senarai tidak dapat dibaca';

  @override
  String get categoryErrorBody => 'Cuba lagi sebentar lagi.';

  @override
  String get categoryMoreFailed => 'Tidak dapat memuatkan lagi';

  @override
  String get categoryOpenFailed => 'Tiada apl yang boleh membuka fail ini.';

  @override
  String get categoryNoAccessBody =>
      'Benarkan akses untuk menyenaraikan foto dan video mengikut saiz.';

  @override
  String get categoryAudioNoAccessTitle => 'Akses audio dimatikan';

  @override
  String get categoryAudioNoAccessBody =>
      'Hanya untuk senarai ini. Bahagian lain apl berfungsi seperti biasa.';

  @override
  String get categoryEmptyAudioTitle => 'Belum ada fail audio';

  @override
  String get categoryEmptyAudioBody =>
      'Fail audio pada telefon ini akan muncul di sini.';

  @override
  String get categoryItemAudio => 'Fail audio';

  @override
  String get trashSelectAll => 'Pilih semua';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipilih',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Item dipilih';

  @override
  String get trashRestoreButton => 'Pulihkan';

  @override
  String get trashActionsButton => 'Padam atau pulihkan';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipadamkan secara kekal',
    );
    return '$_temp0 · $size dibebaskan';
  }

  @override
  String get trashDeleteFailed =>
      'Tidak dapat memadam. Senarai telah dibaca semula.';

  @override
  String get historyFreedNote =>
      'dibebaskan melalui pemadaman kekal. Pengalihan ke sampah tidak dikira.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size dibebaskan';
  }

  @override
  String get historyEmptyTitle => 'Belum ada pembersihan';

  @override
  String get historyEmptyBody =>
      'Setiap pemadaman atau pemulihan direkodkan di sini.';

  @override
  String get historyErrorTitle => 'Tidak dapat membaca sejarah';

  @override
  String get historyErrorBody => 'Foto anda tidak terjejas.';

  @override
  String get settingsPolicyOffline =>
      'Tiada rangkaian, jadi dasar privasi belum dapat dibuka.';

  @override
  String get settingsAdChoices => 'Pilihan privasi iklan';

  @override
  String get settingsAdChoicesOffline =>
      'Tiada rangkaian, jadi pilihan privasi iklan belum dapat dibuka.';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageSystem => 'Lalai sistem';

  @override
  String get translationReportTitle => 'Laporkan ralat terjemahan';

  @override
  String get translationReportSubject => 'Ralat terjemahan KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Skrin:\n\nTeks yang salah:\n\nTeks yang lebih baik:\n\n---\nBahasa apl: $language\nVersi apl: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Beli sekali, tiada langganan.';

  @override
  String get proColFeature => 'Ciri';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Termasuk';

  @override
  String get proFeatureAnalysis => 'Analisis storan, What-if, sebab';

  @override
  String get proFeatureDuplicates => 'Foto pendua dan foto berturutan';

  @override
  String get proFeatureSimilar => 'Foto hampir serupa di seluruh pustaka';

  @override
  String get proFeatureAds => 'Iklan';

  @override
  String get proNotIncluded => 'Tidak termasuk';

  @override
  String get proAdsFree => 'Ya';

  @override
  String get proAdsPro => 'Tidak';

  @override
  String proBuyButton(String price) {
    return 'Beli sekali · $price';
  }

  @override
  String get proPriceLoading => 'Mendapatkan harga…';

  @override
  String get proPriceError =>
      'Tidak dapat memuatkan harga. Semak sambungan rangkaian.';

  @override
  String get proPending =>
      'Pembelian belum selesai. Pro dibuka apabila Google Play mengesahkan.';

  @override
  String get proNotFound => 'Tiada pembelian ditemui pada akaun ini.';

  @override
  String get proRestoreFailed =>
      'Tidak dapat menghubungi Google Play. Cuba lagi.';

  @override
  String get proBuyFailed => 'Pembelian tidak berjaya. Cuba lagi.';

  @override
  String get proSuccessTitle => 'KeepSift Pro diaktifkan';

  @override
  String get proSuccessBody => 'Iklan dimatikan.';

  @override
  String get proContinue => 'Teruskan';

  @override
  String get proRestoreButton => 'Pulihkan pembelian';

  @override
  String get proClose => 'Tutup';

  @override
  String get settingsProSubtitle => 'Tanpa iklan, beli sekali';

  @override
  String get settingsProOwned => 'Aktif. Tiada iklan.';

  @override
  String get settingsProPending => 'Menunggu pengesahan Google Play';

  @override
  String get proRestoredSnack => 'Pro dipulihkan';

  @override
  String get settingsSensitivityTitle => 'Kepekaan foto hampir serupa';

  @override
  String get settingsSensitivityBody => 'Lebih ketat, kurang kesilapan.';

  @override
  String get settingsSensitivityLabel => 'Kepekaan';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Mampatkan foto';

  @override
  String get compressLevelLabel => 'Tahap pemampatan';

  @override
  String get compressLevelSafe => 'Selamat';

  @override
  String get compressLevelBalanced => 'Seimbang';

  @override
  String get compressLevelMax => 'Maksimum';

  @override
  String get compressDescSafe =>
      'Mengekalkan resolusi penuh, tarikh dan butiran setiap foto.';

  @override
  String get compressDescBalanced =>
      'Mengurangkan saiz secara sederhana dan mengekalkan tarikh serta butiran setiap foto.';

  @override
  String get compressDescMax =>
      'Menghasilkan fail terkecil dan mengekalkan tarikh serta butiran setiap foto. Butiran halus mungkin menjadi lebih lembut.';

  @override
  String get compressFilterLabel => 'Status pemampatan';

  @override
  String get compressFilterNot => 'Belum dimampatkan';

  @override
  String get compressFilterDone => 'Telah dimampatkan';

  @override
  String get compressDoneNote =>
      'Termasuk foto asal yang telah dimampatkan dan salinannya. Tidak boleh dimampatkan lagi.';

  @override
  String get compressBadge => 'Dimampatkan';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, telah dimampatkan';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → kira-kira $after';
  }

  @override
  String get compressKept => 'Foto asal anda tidak diubah.';

  @override
  String get compressPick => 'Pilih foto untuk melihat anggaran.';

  @override
  String get compressEstimating =>
      'Memampatkan beberapa foto untuk membuat anggaran…';

  @override
  String get compressEstimateFailed => 'Tidak dapat menganggar penjimatan.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mampatkan $count foto',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Imbasan sedang berjalan. Anda boleh memampatkan selepas selesai.';

  @override
  String get compressNoLocation =>
      'Salinan termampat tidak akan menyimpan lokasi foto diambil, kerana membaca lokasi dalam foto tidak dibenarkan.';

  @override
  String get compressAllow => 'Benarkan';

  @override
  String get compressEmptyTitle => 'Tiada foto untuk dimampatkan';

  @override
  String get compressEmptyBody =>
      'Foto anda sudah kecil, atau akses tidak dibenarkan.';

  @override
  String get compressAllDoneTitle => 'Tiada lagi foto untuk dimampatkan';

  @override
  String get compressAllDoneBody =>
      'Foto yang dimampatkan ada di Telah dimampatkan.';

  @override
  String get compressViewDone => 'Lihat foto yang dimampatkan';

  @override
  String get compressErrorTitle => 'Foto anda tidak dapat dibaca';

  @override
  String get compressErrorBody => 'Tiada fail dicipta atau dipadam.';

  @override
  String get compressBusy =>
      'Imbasan sedang berjalan. Cuba lagi selepas selesai.';

  @override
  String get compressStartFailed =>
      'Tidak dapat memulakan pemampatan. Cuba lagi.';

  @override
  String get compressRunTitle => 'Memampatkan';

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
  String get compressPreparing => 'Sedang bersedia';

  @override
  String get compressProgressLabel => 'Kemajuan pemampatan';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salinan termampat dibuat',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Disimpan dalam Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done foto dimampatkan, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped dilangkau',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto tidak dapat dibaca.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foto sudah cukup kecil; pemampatan tidak menjimatkan ruang lagi.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berhenti selepas $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ruang habis selepas $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salinan yang dibuat dikekalkan.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Alihkan foto asal ke sampah, kemudian padam kekal untuk mendapatkan ruang.';

  @override
  String get compressResultNoAccess => 'Akses foto telah ditarik balik.';

  @override
  String get compressResultFailed => 'Berlaku ralat semasa memampatkan.';

  @override
  String get compressResultOriginals => 'Foto asal, tidak diubah';

  @override
  String get compressResultCopies => 'Salinan baharu';

  @override
  String compressResultExtra(String size) {
    return 'Telefon anda kini menggunakan $size lagi. Ruang hanya berkurang selepas foto asal dipadam kekal.';
  }

  @override
  String get compressTrashOriginalsButton => 'Alih foto asal ke sampah';

  @override
  String get compressKeepOriginalsButton => 'Simpan foto asal';

  @override
  String get compressCopiesGone =>
      'Salinan termampat hilang atau berubah, jadi foto asal kekal.';

  @override
  String get compressNoSpaceTitle => 'Ruang tidak cukup untuk salinan';

  @override
  String get compressNoSpaceBody =>
      'Foto asal anda tidak diubah. Kosongkan sedikit ruang, kemudian cuba lagi.';

  @override
  String get compressFailedTitle => 'Foto tidak dapat dimampatkan';

  @override
  String get compressFailedBody =>
      'Foto asal anda tidak diubah. Tiada salinan dibuat.';

  @override
  String get compressNoAccessBody =>
      'Akses foto telah ditarik balik. Foto asal anda tidak diubah.';

  @override
  String get compressAllSmallTitle => 'Foto sudah cukup kecil';

  @override
  String get compressAllSmallBody =>
      'Pemampatan tidak akan menjimatkan ruang, jadi tiada salinan dibuat. Foto asal anda tidak diubah.';

  @override
  String get homeToolsTitle => 'Alat';

  @override
  String get proFeatureCompress => 'Mampatkan foto untuk menjimatkan ruang';
}
