// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Analizar';

  @override
  String get navHome => 'Inicio';

  @override
  String get navTrash => 'Papelera';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get reasonGroupExact => 'Idénticas byte a byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos similares.',
      many: '$count de fotos similares.',
      one: '$count foto similar.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'La foto que se conserva es una favorita.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La foto que se conserva es el original en $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La foto que se conserva tiene la mayor resolución.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La foto que se conserva es la más nítida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La foto que se conserva es la más grande, $size.';
  }

  @override
  String get reasonKeepEarliest =>
      'La foto que se conserva es la copia más antigua.';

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
      other: '$count fotos tomadas en ',
      many: '$count de fotos tomadas en ',
      one: '$count foto tomada en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      many: '$seconds de segundos',
      one: '$seconds segundo',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tomadas en ',
      many: '$count de fotos tomadas en ',
      one: '$count foto tomada en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      many: '$minutes de minutos',
      one: '$minutes minuto',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos tomadas en ',
      many: '$count de fotos tomadas en ',
      one: '$count foto tomada en ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours horas',
      many: '$hours de horas',
      one: '$hours hora',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size libres';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used usados de $total';
  }

  @override
  String get categoryImages => 'Fotos';

  @override
  String get categoryVideos => 'Vídeos';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Apps, sistema y otros';

  @override
  String get categoryNoPermission => 'Sin permiso';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Fotos $images, vídeos $videos, audio $audio, otros $other, libre $free';
  }

  @override
  String get rulerAudioNotMeasured => 'sin medir';

  @override
  String get storageErrorBanner =>
      'No se pudo leer el almacenamiento. Se muestran las últimas cifras.';

  @override
  String get storageErrorTitle => 'No se pudo leer el almacenamiento';

  @override
  String get storageErrorBody =>
      'Algo falló al leer el almacenamiento del teléfono. Inténtalo de nuevo.';

  @override
  String get retryButton => 'Reintentar';

  @override
  String get loadingLabel => 'Cargando';
}
