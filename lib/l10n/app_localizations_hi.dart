// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'स्कैन करें';

  @override
  String get navHome => 'होम';

  @override
  String get navTrash => 'ट्रैश';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get reasonGroupExact => 'बाइट-दर-बाइट एक जैसी।';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिलती-जुलती फ़ोटो।',
      one: '$count मिलती-जुलती फ़ोटो।',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'रखी गई फ़ोटो पसंदीदा है।';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'रखी गई फ़ोटो $bucket में मौजूद मूल फ़ोटो है।';
  }

  @override
  String get reasonKeepHighestResolution =>
      'रखी गई फ़ोटो का रिज़ॉल्यूशन सबसे ज़्यादा है।';

  @override
  String reasonKeepSharpest(String size) {
    return 'रखी गई फ़ोटो सबसे साफ़ है, $size।';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'रखी गई फ़ोटो सबसे बड़ी है, $size।';
  }

  @override
  String get reasonKeepEarliest => 'रखी गई फ़ोटो सबसे पुरानी कॉपी है।';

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
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '$hours घंटे',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }
}
