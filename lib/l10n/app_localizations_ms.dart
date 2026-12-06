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
      other: '$count foto serupa.',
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
}
