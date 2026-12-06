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
}
