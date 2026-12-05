// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Quét';

  @override
  String get reasonGroupExact => 'Giống nhau từng byte.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh chụp trong $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh tương tự.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Ảnh được giữ là ảnh yêu thích.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Giữ bản gốc trong $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Ảnh được giữ có độ phân giải cao nhất.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Ảnh được giữ nét nhất, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Ảnh được giữ có dung lượng lớn nhất, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Ảnh được giữ là bản sớm nhất.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giây',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count phút',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giờ',
    );
    return '$_temp0';
  }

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
}
