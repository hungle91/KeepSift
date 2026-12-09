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
  String get scanStageAnalyze => 'Analizando cada foto';

  @override
  String get scanStageCompare => 'Comparando toda la biblioteca';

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
  String get compressNotificationTitle => 'Comprimiendo fotos';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Progreso de la compresión';

  @override
  String get compressCancelButton => 'Cancelar';

  @override
  String get scanErrorTitle => 'Análisis detenido';

  @override
  String get scanNoAccessBody =>
      'Se retiró el acceso a las fotos. No se ha eliminado nada.';

  @override
  String get scanFailedBody =>
      'Algo falló durante el análisis. No se ha eliminado nada.';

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
  String get onboardingControlTitle => 'Tú decides qué eliminar';

  @override
  String get onboardingControlBody => 'No se elimina nada sin tu confirmación.';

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
  String suggestionTrashTitle(String size) {
    return 'La papelera ocupa $size';
  }

  @override
  String get suggestionTrashBody =>
      'Sigue ocupando espacio hasta que lo elimines definitivamente';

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
  String get resultsTitle => 'Resultados del análisis';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'se pueden liberar de $count grupos',
      many: 'se pueden liberar de $count de grupos',
      one: 'se pueden liberar de $count grupo',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos ilegibles omitidos',
      many: '$count de elementos ilegibles omitidos',
      one: '$count elemento ilegible omitido',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se revisaron $count fotos',
      many: 'Se revisaron $count de fotos',
      one: 'Se revisó $count foto',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filtrar grupos';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterExact => '100 % idénticas';

  @override
  String get filterBurst => 'Ráfagas';

  @override
  String get filterSimilar => 'Similares';

  @override
  String groupTitleExact(String size) {
    return '100 % idénticas · libera $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Ráfaga · libera $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Similares · libera $size';
  }

  @override
  String get groupSelectLabel =>
      'Seleccionar todas las fotos menos la que se conserva';

  @override
  String get thumbKeep => 'Conservar';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, se conserva, sin seleccionar',
      'selected': 'Foto $position, seleccionada',
      'other': 'Foto $position, sin seleccionar',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ver $count fotos más',
      many: 'Ver $count de fotos más',
      one: 'Ver $count foto más',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'No se encontraron fotos duplicadas';

  @override
  String get resultsHomeButton => 'Volver a Inicio';

  @override
  String get adLabel => 'Anuncio';

  @override
  String get resultsErrorBody =>
      'No se pudo leer el resultado del análisis. No se ha eliminado nada.';

  @override
  String get resultsRescanButton => 'Analizar de nuevo';

  @override
  String get resultsFilterEmptyExact => 'Ya no quedan grupos idénticos';

  @override
  String get resultsFilterEmptyBurst => 'Ya no quedan grupos de ráfagas';

  @override
  String get resultsFilterEmptyBody => 'Los demás grupos siguen ahí.';

  @override
  String get resultsShowAll => 'Mostrar todos';

  @override
  String get resultsSimilarButton => 'Buscar fotos similares en la biblioteca';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos seleccionados',
      many: '$count de elementos seleccionados',
      one: '$count elemento seleccionado',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Buscar fotos similares en la biblioteca · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'En la papelera, $size siguen ocupando espacio hasta que los elimines definitivamente.';
  }

  @override
  String get similarTitle => 'Fotos similares';

  @override
  String get whatIfTrashButton => 'Mover a la papelera · deshacer en 30 días';

  @override
  String similarSummary(String groups) {
    return '$groups. Nada seleccionado aún.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Eliminar definitivamente · libera $size ya';
  }

  @override
  String get similarEmptyTitle => 'No se encontraron fotos similares';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Limpiar $count elementos',
      many: 'Limpiar $count de elementos',
      one: 'Limpiar $count elemento',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Volver a los resultados';

  @override
  String get whatIfBarLabel => 'Elementos seleccionados';

  @override
  String get whatIfClose => 'Cerrar';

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

  @override
  String otherSheetTitle(String size) {
    return 'Apps, sistema y otros · $size';
  }

  @override
  String get otherSheetIntro =>
      'Es lo que queda del espacio usado tras restar fotos, vídeos y audio. Incluye:';

  @override
  String get otherSheetApps => 'Apps y sus datos';

  @override
  String get otherSheetSystem => 'El sistema operativo';

  @override
  String get otherSheetFiles => 'Documentos y otros archivos';

  @override
  String get otherSheetNoListing =>
      'KeepSift no pide permiso para listar esta parte.';

  @override
  String get otherSheetLimitedWarning =>
      'Esta parte aún incluye fotos y audio que la app no puede ver.';

  @override
  String get otherSheetPhotosWarning =>
      'Esta parte aún incluye fotos y vídeos que la app no puede ver.';

  @override
  String get otherSheetAudioWarning =>
      'Esta parte aún incluye audio que la app no puede ver.';

  @override
  String get otherSheetGotIt => 'Entendido';

  @override
  String compareTitle(int position, int total) {
    return 'Comparar · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Foto anterior';

  @override
  String get compareNext => 'Foto siguiente';

  @override
  String get compareErrorTitle => 'No se puede abrir la foto';

  @override
  String get compareErrorBody =>
      'Puede que el archivo se haya eliminado o dañado.';

  @override
  String get compareBack => 'Volver';

  @override
  String compareInfoTime(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.Hms(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String compareInfoDate(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.yMd(localeName);
    final String whenString = whenDateFormat.format(when);

    return '$width × $height · $size · $whenString';
  }

  @override
  String groupScreenPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fotos',
      many: '$count de fotos',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Grupo de fotos';

  @override
  String get groupKeepThis => 'Conservar esta foto';

  @override
  String groupSelectPhoto(int position) {
    return 'Seleccionar foto $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Ver foto $position, conservada',
      'other': 'Ver foto $position',
    });
    return '$_temp0';
  }

  @override
  String groupPhotoInfo(DateTime date, DateTime time, String size) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size';
  }

  @override
  String groupPhotoInfoFolder(
    DateTime date,
    DateTime time,
    String size,
    String folder,
  ) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '$dateString $timeString · $size · $folder';
  }

  @override
  String get groupEmptyTitle => 'Este grupo ya no existe';

  @override
  String get groupEmptyBody =>
      'Las fotos se eliminaron o cambiaron en otro sitio.';

  @override
  String get groupEmptyButton => 'Volver a los resultados';

  @override
  String get groupErrorTitle => 'No se puede leer este grupo';

  @override
  String get groupErrorBody => 'No se ha eliminado nada.';

  @override
  String get compareKeepLower => 'Conservar la foto de abajo';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos movidos a la papelera',
      many: '$count de elementos movidos a la papelera',
      one: '$count elemento movido a la papelera',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'No se libera espacio hasta que vacíes la papelera, o como máximo en 30 días.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementos movidos, ',
      many: '$done de elementos movidos, ',
      one: '$done elemento movido, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'quedan $left',
      many: 'quedan $left',
      one: 'queda $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no se pudieron mover y siguen en su sitio.',
      many: '$count de elementos no se pudieron mover y siguen en su sitio.',
      one: '$count elemento no se pudo mover y sigue en su sitio.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Liberado ya';

  @override
  String get cleanupHeldInTrash => 'Ocupado en la papelera';

  @override
  String get cleanupEmptyTrashButton => 'Vaciar la papelera';

  @override
  String get cleanupUndoButton => 'Deshacer';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reintentar $count elementos',
      many: 'Reintentar $count de elementos',
      one: 'Reintentar $count elemento',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Listo';

  @override
  String get cleanupTrashing => 'Moviendo a la papelera';

  @override
  String get cleanupTrashFailed =>
      'No se movió nada a la papelera. Inténtalo de nuevo.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos eliminados definitivamente',
      many: '$count de elementos eliminados definitivamente',
      one: '$count elemento eliminado definitivamente',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free libres de $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementos eliminados, ',
      many: '$done de elementos eliminados, ',
      one: '$done elemento eliminado, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'quedan $left',
      many: 'quedan $left',
      one: 'queda $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos no se pudieron eliminar y siguen en su sitio.',
      many: '$count de elementos no se pudieron eliminar y siguen en su sitio.',
      one: '$count elemento no se pudo eliminar y sigue en su sitio.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Eliminando';

  @override
  String get cleanupDeleteFailed =>
      'Algo salió mal al eliminar. Analiza de nuevo para actualizar la lista.';

  @override
  String get cleanupRestoring => 'Restaurando';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos restaurados',
      many: '$count de elementos restaurados',
      one: '$count elemento restaurado',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementos restaurados, ',
      many: '$done de elementos restaurados, ',
      one: '$done elemento restaurado, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left siguen en la papelera',
      many: '$left siguen en la papelera',
      one: '$left sigue en la papelera',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'No se pudo restaurar. Los elementos siguen en la papelera.';

  @override
  String get trashHeldNote =>
      'en la papelera, todavía ocupan espacio. El sistema los elimina definitivamente en 30 días como máximo.';

  @override
  String get historyTitle => 'Historial de limpieza';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'quedan $days días',
      many: 'quedan $days de días',
      one: 'queda $days día',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Vídeo';

  @override
  String get trashEmptyTitle => 'La papelera está vacía';

  @override
  String get trashEmptyBody =>
      'Lo que muevas aquí se puede restaurar durante 30 días.';

  @override
  String get trashErrorTitle => 'No se pudo leer la papelera';

  @override
  String get trashErrorBody => 'No se ha cambiado nada.';

  @override
  String get trashNoAccessTitle => 'Sin acceso a fotos y vídeos';

  @override
  String get trashNoAccessBody =>
      'Permite el acceso para ver qué hay en la papelera y cuánto espacio ocupa.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Ordenado por tamaño, de mayor a menor.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Seleccionar $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Aún no hay fotos';

  @override
  String get categoryEmptyPhotosBody =>
      'Las fotos de este teléfono aparecerán aquí.';

  @override
  String get categoryEmptyVideosTitle => 'Aún no hay vídeos';

  @override
  String get categoryEmptyVideosBody =>
      'Los vídeos de este teléfono aparecerán aquí.';

  @override
  String get categoryErrorTitle => 'No se pudo leer la lista';

  @override
  String get categoryErrorBody => 'Inténtalo de nuevo en un momento.';

  @override
  String get categoryMoreFailed => 'No se pudo cargar más';

  @override
  String get categoryOpenFailed => 'Ninguna app puede abrir este archivo.';

  @override
  String get categoryNoAccessBody =>
      'Permite el acceso para ver tus fotos y vídeos ordenados por tamaño.';

  @override
  String get categoryAudioNoAccessTitle => 'Sin acceso al audio';

  @override
  String get categoryAudioNoAccessBody =>
      'Solo se usa para esta lista. El resto de la app funciona con normalidad.';

  @override
  String get categoryEmptyAudioTitle => 'Aún no hay archivos de audio';

  @override
  String get categoryEmptyAudioBody =>
      'Los archivos de audio de este teléfono aparecerán aquí.';

  @override
  String get categoryItemAudio => 'Archivo de audio';

  @override
  String get trashSelectAll => 'Seleccionar todo';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos seleccionados',
      many: '$count de elementos seleccionados',
      one: '$count elemento seleccionado',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Elementos seleccionados';

  @override
  String get trashRestoreButton => 'Restaurar';

  @override
  String get trashActionsButton => 'Eliminar o restaurar';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos eliminados definitivamente',
      many: '$count de elementos eliminados definitivamente',
      one: '$count elemento eliminado definitivamente',
    );
    return '$_temp0 · $size liberados';
  }

  @override
  String get trashDeleteFailed =>
      'No se pudo eliminar. La lista se ha vuelto a leer.';

  @override
  String get historyFreedNote =>
      'liberados al eliminar definitivamente. Mover a la papelera no cuenta.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size liberados';
  }

  @override
  String get historyEmptyTitle => 'Aún no hay limpiezas';

  @override
  String get historyEmptyBody =>
      'Cada eliminación o restauración se anota aquí.';

  @override
  String get historyErrorTitle => 'No se pudo leer el historial';

  @override
  String get historyErrorBody => 'Tus fotos no se han visto afectadas.';

  @override
  String get settingsPolicyOffline =>
      'Sin red, así que aún no se puede abrir la política de privacidad.';

  @override
  String get settingsAdChoices => 'Opciones de privacidad de anuncios';

  @override
  String get settingsAdChoicesOffline =>
      'Sin red, así que aún no se pueden abrir las opciones de privacidad de anuncios.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get translationReportTitle => 'Informar de un error de traducción';

  @override
  String get translationReportSubject => 'Error de traducción en KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Pantalla:\n\nTexto incorrecto:\n\nTexto propuesto:\n\n---\nIdioma de la app: $language\nVersión de la app: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Una sola compra, sin suscripción.';

  @override
  String get proColFeature => 'Función';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Incluido';

  @override
  String get proFeatureAnalysis => 'Análisis de espacio, What-if, motivos';

  @override
  String get proFeatureDuplicates => 'Fotos duplicadas y en ráfaga';

  @override
  String get proFeatureSimilar => 'Fotos similares en toda la biblioteca';

  @override
  String get proFeatureAds => 'Anuncios';

  @override
  String get proNotIncluded => 'No incluido';

  @override
  String get proAdsFree => 'Sí';

  @override
  String get proAdsPro => 'No';

  @override
  String proBuyButton(String price) {
    return 'Comprar una vez · $price';
  }

  @override
  String get proPriceLoading => 'Obteniendo el precio…';

  @override
  String get proPriceError =>
      'No se pudo obtener el precio. Revisa tu conexión de red.';

  @override
  String get proPending =>
      'Compra pendiente. Pro se activa cuando Google Play la confirme.';

  @override
  String get proNotFound => 'No se encontró ninguna compra en esta cuenta.';

  @override
  String get proRestoreFailed =>
      'No se pudo conectar con Google Play. Inténtalo de nuevo.';

  @override
  String get proBuyFailed =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get proSuccessTitle => 'KeepSift Pro está activo';

  @override
  String get proSuccessBody => 'Los anuncios están desactivados.';

  @override
  String get proContinue => 'Continuar';

  @override
  String get proRestoreButton => 'Restaurar compra';

  @override
  String get proClose => 'Cerrar';

  @override
  String get settingsProSubtitle => 'Sin anuncios, compra única';

  @override
  String get settingsProOwned => 'Activado. Sin anuncios.';

  @override
  String get settingsProPending => 'Esperando la confirmación de Google Play';

  @override
  String get proRestoredSnack => 'Pro restaurado';

  @override
  String get settingsSensitivityTitle => 'Sensibilidad de fotos similares';

  @override
  String get settingsSensitivityBody => 'Más estricto, menos errores.';

  @override
  String get settingsSensitivityLabel => 'Sensibilidad';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Comprimir fotos';

  @override
  String get compressLevelLabel => 'Nivel de compresión';

  @override
  String get compressLevelSafe => 'Seguro';

  @override
  String get compressLevelBalanced => 'Equilibrado';

  @override
  String get compressLevelMax => 'Máximo';

  @override
  String get compressDescSafe =>
      'Mantiene la resolución completa, la fecha y los detalles de cada foto.';

  @override
  String get compressDescBalanced =>
      'Reduce el tamaño de forma moderada y mantiene la fecha y los detalles de cada foto.';

  @override
  String get compressDescMax =>
      'Genera los archivos más pequeños y mantiene la fecha y los detalles de cada foto. Los detalles finos pueden suavizarse.';

  @override
  String get compressFilterLabel => 'Estado de compresión';

  @override
  String get compressFilterNot => 'Sin comprimir';

  @override
  String get compressFilterDone => 'Comprimidas';

  @override
  String get compressDoneNote =>
      'Incluye originales comprimidos y sus copias. No se pueden comprimir de nuevo.';

  @override
  String get compressBadge => 'Comprimida';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, comprimida';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → unos $after';
  }

  @override
  String get compressKept => 'Tus fotos originales no se tocan.';

  @override
  String get compressPick => 'Elige fotos para ver la estimación.';

  @override
  String get compressEstimating =>
      'Comprimiendo unas pocas fotos para estimar…';

  @override
  String get compressEstimateFailed => 'No se pudo estimar el ahorro.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprimir $count fotos',
      many: 'Comprimir $count fotos',
      one: 'Comprimir $count foto',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Hay un análisis en curso. Podrás comprimir cuando termine.';

  @override
  String get compressNoLocation =>
      'Las copias comprimidas no conservarán dónde se hizo la foto, porque no se permite leer la ubicación de las fotos.';

  @override
  String get compressAllow => 'Permitir';

  @override
  String get compressEmptyTitle => 'No hay fotos que comprimir';

  @override
  String get compressEmptyBody =>
      'Tus fotos ya son pequeñas o no se permite el acceso.';

  @override
  String get compressAllDoneTitle => 'No quedan fotos por comprimir';

  @override
  String get compressAllDoneBody =>
      'Las fotos comprimidas están en Comprimidas.';

  @override
  String get compressViewDone => 'Ver fotos comprimidas';

  @override
  String get compressErrorTitle => 'No se pudieron leer tus fotos';

  @override
  String get compressErrorBody => 'No se creó ni se eliminó ningún archivo.';

  @override
  String get compressBusy =>
      'Hay un análisis en curso. Inténtalo de nuevo cuando termine.';

  @override
  String get compressStartFailed =>
      'No se pudo empezar a comprimir. Inténtalo de nuevo.';

  @override
  String get compressRunTitle => 'Comprimiendo';

  @override
  String compressProgress(int done, int total) {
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
  String get compressPreparing => 'Preparando';

  @override
  String get compressProgressLabel => 'Progreso de la compresión';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copias comprimidas creadas',
      many: '$count de copias comprimidas creadas',
      one: '$count copia comprimida creada',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Guardadas en Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done fotos comprimidas, ',
      many: '$done de fotos comprimidas, ',
      one: '$done foto comprimida, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped omitidas',
      many: '$skipped omitidas',
      one: '$skipped omitida',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No se pudieron leer $count fotos.',
      many: 'No se pudieron leer $count de fotos.',
      one: 'No se pudo leer $count foto.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count fotos ya son lo bastante pequeñas; comprimirlas no ahorra más.',
      many:
          '$count de fotos ya son lo bastante pequeñas; comprimirlas no ahorra más.',
      one: '$count foto ya es lo bastante pequeña; comprimirla no ahorra más.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Detenido tras $count fotos',
      many: 'Detenido tras $count de fotos',
      one: 'Detenido tras $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sin espacio tras $count fotos',
      many: 'Sin espacio tras $count de fotos',
      one: 'Sin espacio tras $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se conservan las $count copias creadas.',
      many: 'Se conservan los $count de copias creadas.',
      one: 'Se conserva la copia creada.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Mueve los originales a la papelera y elimínalos definitivamente para liberar espacio.';

  @override
  String get compressResultNoAccess => 'Se retiró el acceso a las fotos.';

  @override
  String get compressResultFailed => 'Algo salió mal al comprimir.';

  @override
  String get compressResultOriginals => 'Originales, sin tocar';

  @override
  String get compressResultCopies => 'Copias nuevas';

  @override
  String compressResultExtra(String size) {
    return 'Tu teléfono usa ahora $size más. El espacio solo baja cuando los originales se eliminan definitivamente.';
  }

  @override
  String get compressTrashOriginalsButton => 'Mover originales a la papelera';

  @override
  String get compressKeepOriginalsButton => 'Conservar originales';

  @override
  String get compressCopiesGone =>
      'Las copias comprimidas no están o cambiaron, así que los originales se quedan.';

  @override
  String get compressNoSpaceTitle => 'No hay espacio para las copias';

  @override
  String get compressNoSpaceBody =>
      'Tus originales no se tocan. Libera algo de espacio e inténtalo de nuevo.';

  @override
  String get compressFailedTitle => 'No se pudieron comprimir las fotos';

  @override
  String get compressFailedBody =>
      'Tus originales no se tocan. No se creó ninguna copia.';

  @override
  String get compressNoAccessBody =>
      'Se retiró el acceso a las fotos. Tus originales no se tocan.';

  @override
  String get compressAllSmallTitle => 'Las fotos ya son lo bastante pequeñas';

  @override
  String get compressAllSmallBody =>
      'Comprimirlas no ahorraría espacio, así que no se creó ninguna copia. Tus originales no se tocan.';

  @override
  String get homeToolsTitle => 'Herramientas';

  @override
  String get proFeatureCompress => 'Comprimir fotos para ahorrar espacio';
}
