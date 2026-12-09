// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Pindai';

  @override
  String get navHome => 'Beranda';

  @override
  String get navTrash => 'Sampah';

  @override
  String get navSettings => 'Setelan';

  @override
  String get reasonGroupExact => 'Identik hingga ke tiap byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto serupa.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Foto yang disimpan adalah favorit.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Foto yang disimpan adalah foto asli di $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Foto yang disimpan memiliki resolusi tertinggi.';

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
      'Foto yang disimpan adalah salinan paling lama.';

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
      other: '$seconds detik',
    );
    return '$count foto diambil dalam $_temp0.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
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
    return '$used terpakai dari $total';
  }

  @override
  String get categoryImages => 'Foto';

  @override
  String get categoryVideos => 'Video';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Aplikasi, sistem, dan lainnya';

  @override
  String get categoryNoPermission => 'Belum diizinkan';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Foto $images, video $videos, audio $audio, lainnya $other, kosong $free';
  }

  @override
  String get rulerAudioNotMeasured => 'belum diukur';

  @override
  String get storageErrorBanner =>
      'Penyimpanan tidak dapat dibaca. Menampilkan angka terakhir.';

  @override
  String get storageErrorTitle => 'Penyimpanan tidak dapat dibaca';

  @override
  String get storageErrorBody =>
      'Terjadi kesalahan saat membaca penyimpanan ponsel. Coba lagi.';

  @override
  String get retryButton => 'Coba lagi';

  @override
  String get loadingLabel => 'Memuat';

  @override
  String get scanTitle => 'Memindai';

  @override
  String get scanPreparing => 'Bersiap';

  @override
  String get scanStageIndexing => 'Mengindeks pustaka';

  @override
  String get scanStageQuickHash => 'Membandingkan isi';

  @override
  String get scanStageFullHash => 'Memastikan foto identik';

  @override
  String get scanStageBurst => 'Mencari foto berurutan';

  @override
  String get scanStageAnalyze => 'Menganalisis tiap foto';

  @override
  String get scanStageCompare => 'Membandingkan seluruh pustaka';

  @override
  String get scanBackgroundNotify =>
      'Anda bisa meninggalkan layar ini. Pemindaian tetap berjalan dan tampil di notifikasi.';

  @override
  String get scanBackground =>
      'Anda bisa meninggalkan layar ini. Pemindaian tetap berjalan.';

  @override
  String get scanNotifyButton => 'Tampilkan progres di notifikasi';

  @override
  String get scanCancelButton => 'Batal';

  @override
  String get scanNotificationTitle => 'Memindai foto';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Progres pemindaian';

  @override
  String get compressNotificationTitle => 'Mengompresi foto';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Progres kompresi';

  @override
  String get compressCancelButton => 'Batal';

  @override
  String get scanErrorTitle => 'Pemindaian dihentikan';

  @override
  String get scanNoAccessBody =>
      'Izin akses foto dicabut. Tidak ada yang dihapus.';

  @override
  String get scanFailedBody =>
      'Terjadi kesalahan saat memindai. Tidak ada yang dihapus.';

  @override
  String get scanGrantAccessButton => 'Izinkan akses lagi';

  @override
  String get scanProgressLabel => 'Progres pemindaian';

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
  String get onboardingTitle => 'Lihat mengapa ponsel Anda penuh';

  @override
  String get onboardingPermissionTitle => 'Perlu akses ke foto dan video';

  @override
  String get onboardingPermissionBody =>
      'Untuk mengukur ruang dan menemukan duplikat.';

  @override
  String get onboardingPrivacyTitle => 'Foto tidak pernah keluar dari ponsel';

  @override
  String get onboardingPrivacyBody => 'Seluruh analisis berjalan di ponsel.';

  @override
  String get onboardingControlTitle => 'Anda yang memutuskan apa yang dihapus';

  @override
  String get onboardingControlBody =>
      'Tidak ada yang dihapus sebelum Anda konfirmasi.';

  @override
  String get onboardingAnalyticsTitle => 'Kirim data anonim';

  @override
  String get onboardingAnalyticsBody =>
      'Jumlah penggunaan dan kesalahan, tanpa nama file atau foto.';

  @override
  String get onboardingPolicyLink => 'Kebijakan privasi';

  @override
  String get onboardingLater => 'Nanti';

  @override
  String get onboardingAllow => 'Izinkan akses ke foto dan video';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grup foto duplikat · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Hasil pemindaian terakhir';

  @override
  String suggestionTrashTitle(String size) {
    return '$size ditahan di sampah';
  }

  @override
  String get suggestionTrashBody =>
      'Masih memakai ruang sampai dihapus permanen';

  @override
  String get neverScannedTitle => 'Belum pernah dipindai';

  @override
  String get neverScannedBody =>
      'Pindai untuk menemukan foto duplikat dan foto berurutan. Foto tidak pernah keluar dari perangkat Anda.';

  @override
  String get noDuplicatesTitle => 'Tidak ada duplikat';

  @override
  String get noDuplicatesBody =>
      'Pemindaian terakhir tidak menemukan foto duplikat atau foto berurutan.';

  @override
  String get limitedAccessBanner =>
      'Anda hanya mengizinkan sebagian foto. Angka dan hasil pemindaian belum lengkap.';

  @override
  String get limitedAccessAllowAll => 'Izinkan semua';

  @override
  String get resultsTitle => 'Hasil pemindaian';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dapat dibebaskan dari $count grup',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tak terbaca dilewati',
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
  String get filterLabel => 'Filter grup';

  @override
  String get filterAll => 'Semua';

  @override
  String get filterExact => '100% identik';

  @override
  String get filterBurst => 'Foto berurutan';

  @override
  String get filterSimilar => 'Serupa';

  @override
  String groupTitleExact(String size) {
    return '100% identik · membebaskan $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Berurutan · membebaskan $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Serupa · membebaskan $size';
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
      other: 'Tampilkan $count foto lagi',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Tidak ada foto duplikat';

  @override
  String get resultsHomeButton => 'Kembali ke Beranda';

  @override
  String get adLabel => 'Iklan';

  @override
  String get resultsErrorBody =>
      'Hasil pemindaian tidak dapat dibaca. Tidak ada yang dihapus.';

  @override
  String get resultsRescanButton => 'Pindai lagi';

  @override
  String get resultsFilterEmptyExact => 'Tidak ada grup identik tersisa';

  @override
  String get resultsFilterEmptyBurst => 'Tidak ada grup foto berurutan tersisa';

  @override
  String get resultsFilterEmptyBody => 'Grup lainnya masih ada.';

  @override
  String get resultsShowAll => 'Tampilkan semua';

  @override
  String get resultsSimilarButton => 'Temukan foto serupa di pustaka';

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
  String get resultsSimilarButtonPro => 'Temukan foto serupa di pustaka · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Di sampah, $size tetap memakai ruang sampai Anda menghapusnya permanen.';
  }

  @override
  String get similarTitle => 'Foto serupa';

  @override
  String get whatIfTrashButton =>
      'Pindahkan ke sampah · urungkan dalam 30 hari';

  @override
  String similarSummary(String groups) {
    return '$groups. Belum ada yang dipilih.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Hapus permanen · bebaskan $size sekarang';
  }

  @override
  String get similarEmptyTitle => 'Tidak ada foto serupa';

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
  String get homeNoAccessTitle => 'Belum ada izin melihat foto';

  @override
  String get homeNoAccessBody =>
      'Izinkan akses untuk menemukan duplikat. Foto tidak pernah keluar dari ponsel.';

  @override
  String get homeNoAccessButton => 'Beri izin';

  @override
  String get audioNotGrantedNote =>
      'Izin audio belum diberikan, jadi bagian ini dihitung dalam “Aplikasi, sistem, dan lainnya”.';

  @override
  String get viewProgressButton => 'Lihat progres';

  @override
  String otherSheetTitle(String size) {
    return 'Aplikasi, sistem, dan lainnya · $size';
  }

  @override
  String get otherSheetIntro =>
      'Sisa ruang terpakai setelah foto, video, dan audio dikurangkan. Termasuk:';

  @override
  String get otherSheetApps => 'Aplikasi dan datanya';

  @override
  String get otherSheetSystem => 'Sistem operasi';

  @override
  String get otherSheetFiles => 'Dokumen dan file lain';

  @override
  String get otherSheetNoListing =>
      'KeepSift tidak meminta izin untuk merinci bagian ini.';

  @override
  String get otherSheetLimitedWarning =>
      'Bagian ini masih mencakup foto dan audio yang belum diizinkan untuk dilihat aplikasi.';

  @override
  String get otherSheetPhotosWarning =>
      'Bagian ini masih mencakup foto dan video yang belum diizinkan untuk dilihat aplikasi.';

  @override
  String get otherSheetAudioWarning =>
      'Bagian ini masih mencakup audio yang belum diizinkan untuk dilihat aplikasi.';

  @override
  String get otherSheetGotIt => 'Mengerti';

  @override
  String compareTitle(int position, int total) {
    return 'Bandingkan · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Foto sebelumnya';

  @override
  String get compareNext => 'Foto berikutnya';

  @override
  String get compareErrorTitle => 'Tidak dapat membuka foto';

  @override
  String get compareErrorBody => 'File mungkin sudah dihapus atau rusak.';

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
  String get groupFallbackTitle => 'Grup foto';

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
  String get groupEmptyTitle => 'Grup ini sudah tidak ada';

  @override
  String get groupEmptyBody => 'Foto sudah dihapus atau diubah di tempat lain.';

  @override
  String get groupEmptyButton => 'Kembali ke hasil';

  @override
  String get groupErrorTitle => 'Grup ini tidak bisa dibaca';

  @override
  String get groupErrorBody => 'Tidak ada yang dihapus.';

  @override
  String get compareKeepLower => 'Simpan foto bawah sebagai gantinya';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dipindahkan ke sampah',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Tidak ada ruang yang dibebaskan sampai Anda mengosongkan sampah, atau paling lama setelah 30 hari.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done item dipindahkan, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'tersisa $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak dapat dipindahkan dan masih di tempat semula.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Langsung dibebaskan';

  @override
  String get cleanupHeldInTrash => 'Ditahan di sampah';

  @override
  String get cleanupEmptyTrashButton => 'Kosongkan sampah';

  @override
  String get cleanupUndoButton => 'Urungkan';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Coba lagi $count item',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Selesai';

  @override
  String get cleanupTrashing => 'Memindahkan ke sampah';

  @override
  String get cleanupTrashFailed =>
      'Tidak ada yang dipindahkan ke sampah. Coba lagi.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dihapus permanen',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free kosong dari $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done item dihapus, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'tersisa $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak dapat dihapus dan masih di tempat semula.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Menghapus';

  @override
  String get cleanupDeleteFailed =>
      'Terjadi masalah saat menghapus. Pindai lagi untuk memperbarui daftar.';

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
      other: '$left masih di sampah',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Tidak dapat memulihkan. Item masih di sampah.';

  @override
  String get trashHeldNote =>
      'ditahan di sampah, masih memakai ruang. Sistem menghapusnya permanen paling lama setelah 30 hari.';

  @override
  String get historyTitle => 'Riwayat pembersihan';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'sisa $days hari',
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
      'Item yang Anda pindahkan ke sini dapat dipulihkan selama 30 hari.';

  @override
  String get trashErrorTitle => 'Tidak dapat membaca sampah';

  @override
  String get trashErrorBody => 'Tidak ada yang berubah.';

  @override
  String get trashNoAccessTitle => 'Akses foto dan video nonaktif';

  @override
  String get trashNoAccessBody =>
      'Izinkan akses untuk melihat isi sampah dan ruang yang dipakainya.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Diurutkan menurut ukuran, terbesar dulu.';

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
      'Foto di ponsel ini akan muncul di sini.';

  @override
  String get categoryEmptyVideosTitle => 'Belum ada video';

  @override
  String get categoryEmptyVideosBody =>
      'Video di ponsel ini akan muncul di sini.';

  @override
  String get categoryErrorTitle => 'Daftar tidak dapat dibaca';

  @override
  String get categoryErrorBody => 'Coba lagi sebentar lagi.';

  @override
  String get categoryMoreFailed => 'Tidak dapat memuat lebih banyak';

  @override
  String get categoryOpenFailed =>
      'Tidak ada aplikasi yang bisa membuka file ini.';

  @override
  String get categoryNoAccessBody =>
      'Izinkan akses untuk menampilkan foto dan video menurut ukuran.';

  @override
  String get categoryAudioNoAccessTitle => 'Akses audio nonaktif';

  @override
  String get categoryAudioNoAccessBody =>
      'Hanya untuk daftar ini. Bagian lain aplikasi tetap berjalan seperti biasa.';

  @override
  String get categoryEmptyAudioTitle => 'Belum ada file audio';

  @override
  String get categoryEmptyAudioBody =>
      'File audio di ponsel ini akan muncul di sini.';

  @override
  String get categoryItemAudio => 'File audio';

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
  String get trashActionsButton => 'Hapus atau pulihkan';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dihapus permanen',
    );
    return '$_temp0 · $size dibebaskan';
  }

  @override
  String get trashDeleteFailed =>
      'Tidak dapat menghapus. Daftar telah dibaca ulang.';

  @override
  String get historyFreedNote =>
      'dibebaskan dengan hapus permanen. Memindahkan ke sampah tidak dihitung.';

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
      'Setiap penghapusan atau pemulihan dicatat di sini.';

  @override
  String get historyErrorTitle => 'Tidak dapat membaca riwayat';

  @override
  String get historyErrorBody => 'Foto Anda tidak terpengaruh.';

  @override
  String get settingsPolicyOffline =>
      'Tidak ada jaringan, jadi kebijakan privasi belum bisa dibuka.';

  @override
  String get settingsAdChoices => 'Pilihan privasi iklan';

  @override
  String get settingsAdChoicesOffline =>
      'Tidak ada jaringan, jadi pilihan privasi iklan belum bisa dibuka.';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageSystem => 'Default sistem';

  @override
  String get translationReportTitle => 'Laporkan kesalahan terjemahan';

  @override
  String get translationReportSubject => 'Kesalahan terjemahan KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Layar:\n\nTeks yang salah:\n\nTeks yang lebih baik:\n\n---\nBahasa aplikasi: $language\nVersi aplikasi: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Beli sekali, tanpa langganan.';

  @override
  String get proColFeature => 'Fitur';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Termasuk';

  @override
  String get proFeatureAnalysis => 'Analisis penyimpanan, What-if, alasan';

  @override
  String get proFeatureDuplicates => 'Foto duplikat dan foto berurutan';

  @override
  String get proFeatureSimilar => 'Foto serupa di seluruh pustaka';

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
  String get proPriceLoading => 'Mengambil harga…';

  @override
  String get proPriceError =>
      'Tidak bisa mengambil harga. Periksa koneksi jaringan.';

  @override
  String get proPending =>
      'Pembelian tertunda. Pro aktif setelah Google Play mengonfirmasi.';

  @override
  String get proNotFound => 'Tidak ada pembelian di akun ini.';

  @override
  String get proRestoreFailed =>
      'Tidak bisa terhubung ke Google Play. Coba lagi.';

  @override
  String get proBuyFailed => 'Pembelian tidak berhasil. Coba lagi.';

  @override
  String get proSuccessTitle => 'KeepSift Pro aktif';

  @override
  String get proSuccessBody => 'Iklan dimatikan.';

  @override
  String get proContinue => 'Lanjut';

  @override
  String get proRestoreButton => 'Pulihkan pembelian';

  @override
  String get proClose => 'Tutup';

  @override
  String get settingsProSubtitle => 'Tanpa iklan, sekali beli';

  @override
  String get settingsProOwned => 'Aktif. Tanpa iklan.';

  @override
  String get settingsProPending => 'Menunggu konfirmasi Google Play';

  @override
  String get proRestoredSnack => 'Pro dipulihkan';

  @override
  String get settingsSensitivityTitle => 'Sensitivitas foto serupa';

  @override
  String get settingsSensitivityBody => 'Lebih ketat, lebih sedikit salah.';

  @override
  String get settingsSensitivityLabel => 'Sensitivitas';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Kompres foto';

  @override
  String get compressLevelLabel => 'Tingkat kompresi';

  @override
  String get compressLevelSafe => 'Aman';

  @override
  String get compressLevelBalanced => 'Seimbang';

  @override
  String get compressLevelMax => 'Maksimum';

  @override
  String get compressDescSafe =>
      'Mempertahankan resolusi penuh, tanggal, dan detail setiap foto.';

  @override
  String get compressDescBalanced =>
      'Mengurangi ukuran secukupnya dan mempertahankan tanggal serta detail setiap foto.';

  @override
  String get compressDescMax =>
      'Membuat file terkecil dan mempertahankan tanggal serta detail setiap foto. Detail halus bisa jadi lebih lembut.';

  @override
  String get compressFilterLabel => 'Status kompresi';

  @override
  String get compressFilterNot => 'Belum dikompres';

  @override
  String get compressFilterDone => 'Sudah dikompres';

  @override
  String get compressDoneNote =>
      'Termasuk foto asli yang sudah dikompres dan salinannya. Tidak bisa dikompres lagi.';

  @override
  String get compressBadge => 'Dikompres';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, sudah dikompres';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → sekitar $after';
  }

  @override
  String get compressKept => 'Foto asli Anda tidak diubah.';

  @override
  String get compressPick => 'Pilih foto untuk melihat perkiraan.';

  @override
  String get compressEstimating =>
      'Mengompres beberapa foto untuk memperkirakan…';

  @override
  String get compressEstimateFailed => 'Tidak dapat memperkirakan penghematan.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kompres $count foto',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Pemindaian sedang berjalan. Anda bisa mengompres setelah selesai.';

  @override
  String get compressNoLocation =>
      'Salinan terkompres tidak akan menyimpan lokasi pengambilan foto, karena membaca lokasi di foto tidak diizinkan.';

  @override
  String get compressAllow => 'Izinkan';

  @override
  String get compressEmptyTitle => 'Tidak ada foto untuk dikompres';

  @override
  String get compressEmptyBody =>
      'Foto Anda sudah kecil, atau akses tidak diizinkan.';

  @override
  String get compressAllDoneTitle => 'Tidak ada foto lagi untuk dikompres';

  @override
  String get compressAllDoneBody =>
      'Foto yang sudah dikompres ada di Sudah dikompres.';

  @override
  String get compressViewDone => 'Lihat foto yang dikompres';

  @override
  String get compressErrorTitle => 'Foto Anda tidak dapat dibaca';

  @override
  String get compressErrorBody => 'Tidak ada file yang dibuat atau dihapus.';

  @override
  String get compressBusy =>
      'Pemindaian sedang berjalan. Coba lagi setelah selesai.';

  @override
  String get compressStartFailed => 'Tidak dapat memulai kompresi. Coba lagi.';

  @override
  String get compressRunTitle => 'Mengompresi';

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
  String get compressPreparing => 'Bersiap';

  @override
  String get compressProgressLabel => 'Progres kompresi';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salinan terkompres dibuat',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Disimpan di Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done foto dikompres, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped dilewati',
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
          '$count foto sudah cukup kecil; kompresi tidak menghemat ruang lagi.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Berhenti setelah $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ruang habis setelah $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count salinan yang dibuat tetap disimpan.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Pindahkan foto asli ke sampah, lalu hapus permanen untuk menambah ruang.';

  @override
  String get compressResultNoAccess => 'Izin akses foto dicabut.';

  @override
  String get compressResultFailed => 'Terjadi kesalahan saat mengompresi.';

  @override
  String get compressResultOriginals => 'Foto asli, tidak diubah';

  @override
  String get compressResultCopies => 'Salinan baru';

  @override
  String compressResultExtra(String size) {
    return 'Ponsel Anda kini memakai $size lebih banyak. Ruang terpakai baru berkurang setelah foto asli dihapus permanen.';
  }

  @override
  String get compressTrashOriginalsButton => 'Pindahkan foto asli ke sampah';

  @override
  String get compressKeepOriginalsButton => 'Simpan foto asli';

  @override
  String get compressCopiesGone =>
      'Salinan terkompres hilang atau berubah, jadi foto asli tetap ada.';

  @override
  String get compressNoSpaceTitle => 'Ruang tidak cukup untuk salinan';

  @override
  String get compressNoSpaceBody =>
      'Foto asli Anda tidak diubah. Kosongkan sebagian ruang, lalu coba lagi.';

  @override
  String get compressFailedTitle => 'Foto tidak dapat dikompres';

  @override
  String get compressFailedBody =>
      'Foto asli Anda tidak diubah. Tidak ada salinan yang dibuat.';

  @override
  String get compressNoAccessBody =>
      'Izin akses foto dicabut. Foto asli Anda tidak diubah.';

  @override
  String get compressAllSmallTitle => 'Foto sudah cukup kecil';

  @override
  String get compressAllSmallBody =>
      'Kompresi tidak menghemat ruang, jadi tidak ada salinan yang dibuat. Foto asli Anda tidak diubah.';

  @override
  String get homeToolsTitle => 'Alat';

  @override
  String get proFeatureCompress => 'Kompres foto untuk menghemat ruang';
}
