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
  String get reasonGroupExact => 'Byte voor byte identiek.';

  @override
  String reasonGroupBurst(int count, String duration) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto\'s genomen binnen $duration.',
      one: '$count foto genomen binnen $duration.',
    );
    return '$_temp0';
  }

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
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seconden',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuten',
      one: '$count minuut',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uur',
      one: '$count uur',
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
