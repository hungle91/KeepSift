// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scannen';

  @override
  String get navHome => 'Home';

  @override
  String get navTrash => 'Prullenbak';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get reasonGroupExact => 'Byte voor byte identiek.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vergelijkbare foto\'s.',
      one: '$count vergelijkbare foto.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'De bewaarde foto is een favoriet.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'De bewaarde foto is het origineel in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'De bewaarde foto heeft de hoogste resolutie.';

  @override
  String reasonKeepSharpest(String size) {
    return 'De bewaarde foto is het scherpst, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'De bewaarde foto is het grootst, $size.';
  }

  @override
  String get reasonKeepEarliest => 'De bewaarde foto is de oudste kopie.';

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
      other: '$count foto\'s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '$seconds seconde',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0$_temp1.';
  }
}
