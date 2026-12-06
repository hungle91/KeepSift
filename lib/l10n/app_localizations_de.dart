// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scannen';

  @override
  String get navHome => 'Start';

  @override
  String get navTrash => 'Papierkorb';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get reasonGroupExact => 'Byte für Byte identisch.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ähnliche Fotos.',
      one: '$count ähnliches Foto.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Das behaltene Foto ist ein Favorit.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Das behaltene Foto ist das Original in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Das behaltene Foto hat die höchste Auflösung.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Das behaltene Foto ist am schärfsten, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Das behaltene Foto ist am größten, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Das behaltene Foto ist die älteste Kopie.';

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
      other: '$count Fotos innerhalb von ',
      one: '$count Foto innerhalb von ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '$seconds Sekunde',
    );
    return '$_temp0$_temp1 aufgenommen.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos innerhalb von ',
      one: '$count Foto innerhalb von ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0$_temp1 aufgenommen.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos innerhalb von ',
      one: '$count Foto innerhalb von ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    return '$_temp0$_temp1 aufgenommen.';
  }

  @override
  String storageFree(String size) {
    return '$size frei';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used von $total belegt';
  }

  @override
  String get categoryImages => 'Fotos';

  @override
  String get categoryVideos => 'Videos';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Apps, System und Sonstiges';

  @override
  String get categoryNoPermission => 'Nicht erlaubt';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Fotos $images, Videos $videos, Audio $audio, Sonstiges $other, frei $free';
  }

  @override
  String get rulerAudioNotMeasured => 'nicht gemessen';

  @override
  String get storageErrorBanner =>
      'Speicher nicht lesbar. Letzte Werte werden angezeigt.';

  @override
  String get storageErrorTitle => 'Speicher nicht lesbar';

  @override
  String get storageErrorBody =>
      'Beim Lesen des Telefonspeichers ist ein Fehler aufgetreten. Versuche es erneut.';

  @override
  String get retryButton => 'Erneut versuchen';

  @override
  String get loadingLabel => 'Wird geladen';
}
