// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scansiona';

  @override
  String get navHome => 'Home';

  @override
  String get navTrash => 'Cestino';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get reasonGroupExact => 'Identiche byte per byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto simili.',
      many: '$count di foto simili.',
      one: '$count foto simile.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La foto mantenuta è tra i preferiti.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La foto mantenuta è l\'originale in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La foto mantenuta ha la risoluzione più alta.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La foto mantenuta è la più nitida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La foto mantenuta è la più grande, $size.';
  }

  @override
  String get reasonKeepEarliest => 'La foto mantenuta è la copia più vecchia.';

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
      other: '$count foto scattate in ',
      many: '$count di foto scattate in ',
      one: '$count foto scattata in ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      many: '$seconds di secondi',
      one: '$seconds secondo',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto scattate in ',
      many: '$count di foto scattate in ',
      one: '$count foto scattata in ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuti',
      many: '$minutes di minuti',
      one: '$minutes minuto',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto scattate in ',
      many: '$count di foto scattate in ',
      one: '$count foto scattata in ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      many: '$hours di ore',
      one: '$hours ora',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size liberi';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used usati su $total';
  }

  @override
  String get categoryImages => 'Foto';

  @override
  String get categoryVideos => 'Video';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'App, sistema e altro';

  @override
  String get categoryNoPermission => 'Non consentito';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Foto $images, video $videos, audio $audio, altro $other, liberi $free';
  }

  @override
  String get rulerAudioNotMeasured => 'non misurato';

  @override
  String get storageErrorBanner =>
      'Impossibile leggere la memoria. Vengono mostrati gli ultimi valori.';

  @override
  String get storageErrorTitle => 'Memoria non leggibile';

  @override
  String get storageErrorBody =>
      'Errore durante la lettura della memoria del telefono. Riprova.';

  @override
  String get retryButton => 'Riprova';

  @override
  String get loadingLabel => 'Caricamento';
}
