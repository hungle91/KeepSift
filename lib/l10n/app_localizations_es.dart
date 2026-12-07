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

  @override
  String get scanTitle => 'Analizando';

  @override
  String get scanPreparing => 'Preparando';

  @override
  String get scanStageIndexing => 'Indexando la biblioteca';

  @override
  String get scanStageQuickHash => 'Comparando contenido';

  @override
  String get scanStageFullHash => 'Confirmando fotos idénticas';

  @override
  String get scanStageBurst => 'Buscando ráfagas';

  @override
  String get scanBackgroundNotify =>
      'Puedes salir de esta pantalla. El análisis sigue y aparece en una notificación.';

  @override
  String get scanBackground =>
      'Puedes salir de esta pantalla. El análisis sigue en curso.';

  @override
  String get scanNotifyButton => 'Mostrar el progreso en una notificación';

  @override
  String get scanCancelButton => 'Cancelar';

  @override
  String get scanNotificationTitle => 'Analizando fotos';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Progreso del análisis';

  @override
  String get scanErrorTitle => 'Análisis detenido';

  @override
  String get scanNoAccessBody =>
      'Se retiró el acceso a las fotos. No se ha borrado nada.';

  @override
  String get scanFailedBody =>
      'Algo falló durante el análisis. No se ha borrado nada.';

  @override
  String get scanGrantAccessButton => 'Permitir acceso de nuevo';

  @override
  String get scanProgressLabel => 'Progreso del análisis';

  @override
  String scanProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString / $totalString';
  }

  @override
  String get onboardingTitle => 'Descubre por qué tu teléfono está lleno';

  @override
  String get onboardingPermissionTitle => 'Necesita acceso a fotos y vídeos';

  @override
  String get onboardingPermissionBody =>
      'Para medir el espacio y encontrar duplicados.';

  @override
  String get onboardingPrivacyTitle => 'Las fotos nunca salen del teléfono';

  @override
  String get onboardingPrivacyBody =>
      'Todo el análisis se hace en el teléfono.';

  @override
  String get onboardingControlTitle => 'Tú decides qué borrar';

  @override
  String get onboardingControlBody => 'No se borra nada sin tu confirmación.';

  @override
  String get onboardingAnalyticsTitle => 'Enviar datos anónimos';

  @override
  String get onboardingAnalyticsBody =>
      'Número de usos y errores, sin nombres de archivo ni fotos.';

  @override
  String get onboardingPolicyLink => 'Política de privacidad';

  @override
  String get onboardingLater => 'Más tarde';

  @override
  String get onboardingAllow => 'Permitir acceso a fotos y vídeos';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupos de fotos duplicadas · $size',
      many: '$count de grupos de fotos duplicadas · $size',
      one: '$count grupo de fotos duplicadas · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Resultado del último análisis';

  @override
  String get neverScannedTitle => 'Aún sin analizar';

  @override
  String get neverScannedBody =>
      'Analiza para encontrar fotos duplicadas y ráfagas. Las fotos nunca salen de tu dispositivo.';

  @override
  String get noDuplicatesTitle => 'No se encontraron duplicados';

  @override
  String get noDuplicatesBody =>
      'El último análisis no encontró fotos duplicadas ni ráfagas.';

  @override
  String get limitedAccessBanner =>
      'Solo permitiste algunas fotos. Las cifras y los resultados del análisis están incompletos.';

  @override
  String get limitedAccessAllowAll => 'Permitir todas';

  @override
  String get homeNoAccessTitle => 'Sin permiso para ver fotos';

  @override
  String get homeNoAccessBody =>
      'Permite el acceso para encontrar duplicados. Las fotos nunca salen del teléfono.';

  @override
  String get homeNoAccessButton => 'Permitir acceso';

  @override
  String get audioNotGrantedNote =>
      'No hay permiso de audio, así que esta parte se cuenta en «Apps, sistema y otros».';

  @override
  String get viewProgressButton => 'Ver progreso';
}
