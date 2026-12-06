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
  String get navHome => 'Главная';

  @override
  String get navTrash => 'Корзина';

  @override
  String get navSettings => 'Настройки';

  @override
  String get reasonGroupExact => 'Совпадают побайтно.';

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

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0$_temp1.';
  }
}
