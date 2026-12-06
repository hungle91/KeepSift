// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scan';

  @override
  String get navHome => 'Home';

  @override
  String get navTrash => 'Trash';

  @override
  String get navSettings => 'Settings';

  @override
  String get reasonGroupExact => 'Identical down to the byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count similar photos.',
      one: '$count similar photo.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'The kept photo is a favorite.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'The kept photo is the original in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'The kept photo has the highest resolution.';

  @override
  String reasonKeepSharpest(String size) {
    return 'The kept photo is the sharpest, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'The kept photo is the largest, $size.';
  }

  @override
  String get reasonKeepEarliest => 'The kept photo is the oldest copy.';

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
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '$seconds second',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '$hours hour',
    );
    return '$_temp0$_temp1.';
  }
}

/// The translations for English (`en_XA`).
class AppLocalizationsEnXa extends AppLocalizationsEn {
  AppLocalizationsEnXa() : super('en_XA');

  @override
  String get appTitle => '[ĶééþŠîƒţ~]';

  @override
  String get scanButton => '[Šçåñ]';

  @override
  String get navHome => '[Ĥöɱé]';

  @override
  String get navTrash => '[Ţŕåšĥ]';

  @override
  String get navSettings => '[Šéţţîñĝš~]';

  @override
  String get reasonGroupExact => '[Îðéñţîçåļ ðöŵñ ţö ţĥé ƀýţé.~~~~~~~~]';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count šîɱîļåŕ þĥöţöš.',
      one: '$count šîɱîļåŕ þĥöţö.',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String get reasonKeepFavorite => '[Ţĥé ķéþţ þĥöţö îš å ƒåṽöŕîţé.~~~~~~~~~]';

  @override
  String reasonKeepOriginal(String bucket) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé öŕîĝîñåļ îñ $bucket.~~~~~~~~~~~]';
  }

  @override
  String get reasonKeepHighestResolution =>
      '[Ţĥé ķéþţ þĥöţö ĥåš ţĥé ĥîĝĥéšţ ŕéšöļûţîöñ.~~~~~~~~~~~~~]';

  @override
  String reasonKeepSharpest(String size) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé šĥåŕþéšţ, $size.~~~~~~~~~~]';
  }

  @override
  String reasonKeepLargest(String size) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé ļåŕĝéšţ, $size.~~~~~~~~~~]';
  }

  @override
  String get reasonKeepEarliest =>
      '[Ţĥé ķéþţ þĥöţö îš ţĥé öļðéšţ çöþý.~~~~~~~~~~]';

  @override
  String sizeBytes(String value) {
    return '[$value Ɓ]';
  }

  @override
  String sizeKilobytes(String value) {
    return '[$value ķƁ]';
  }

  @override
  String sizeMegabytes(String value) {
    return '[$value ṀƁ]';
  }

  @override
  String sizeGigabytes(String value) {
    return '[$value ĜƁ]';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '[$group $keeper]';
  }

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds šéçöñðš',
      one: '$seconds šéçöñð',
    );
    return '[$_temp0$_temp1.~~~~~~~~~]';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ɱîñûţéš',
      one: '$minutes ɱîñûţé',
    );
    return '[$_temp0$_temp1.~~~~~~~~~]';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ĥöûŕš',
      one: '$hours ĥöûŕ',
    );
    return '[$_temp0$_temp1.~~~~~~~~]';
  }
}
