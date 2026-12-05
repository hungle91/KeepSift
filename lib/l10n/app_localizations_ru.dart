// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Сканировать';

  @override
  String get reasonGroupExact => 'Совпадают побайтно.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за $duration.',
      many: '$count снимков сделано за $duration.',
      few: '$count снимка сделаны за $duration.',
      one: '$count снимок сделан за $duration.',
    );
    return '$_temp0';
  }

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count похожего снимка.',
      many: '$count похожих снимков.',
      few: '$count похожих снимка.',
      one: '$count похожий снимок.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Сохраняемый снимок в избранном.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Сохраняемый снимок — оригинал в папке $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'У сохраняемого снимка самое высокое разрешение.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Сохраняемый снимок самый чёткий, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Сохраняемый снимок самый большой, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Сохраняемый снимок — самая ранняя копия.';

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '$count секунду',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минуту',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа',
      many: '$count часов',
      few: '$count часа',
      one: '$count час',
    );
    return '$_temp0';
  }

  @override
  String sizeBytes(String value) {
    return '$value Б';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value кБ';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value МБ';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value ГБ';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '$group $keeper';
  }
}
