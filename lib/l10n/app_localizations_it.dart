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
  String get reasonKeepFavorite => 'La foto da tenere è tra i preferiti.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'La foto da tenere è l’originale in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'La foto da tenere ha la risoluzione più alta.';

  @override
  String reasonKeepSharpest(String size) {
    return 'La foto da tenere è la più nitida, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'La foto da tenere è la più grande, $size.';
  }

  @override
  String get reasonKeepEarliest => 'La foto da tenere è la copia più vecchia.';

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

  @override
  String get scanTitle => 'Scansione in corso';

  @override
  String get scanPreparing => 'Preparazione';

  @override
  String get scanStageIndexing => 'Indicizzazione della libreria';

  @override
  String get scanStageQuickHash => 'Confronto dei contenuti';

  @override
  String get scanStageFullHash => 'Conferma delle foto identiche';

  @override
  String get scanStageBurst => 'Ricerca degli scatti in sequenza';

  @override
  String get scanStageAnalyze => 'Analisi di ogni foto';

  @override
  String get scanStageCompare => 'Confronto dell’intera libreria';

  @override
  String get scanBackgroundNotify =>
      'Puoi lasciare questa schermata. La scansione continua e compare in una notifica.';

  @override
  String get scanBackground =>
      'Puoi lasciare questa schermata. La scansione continua.';

  @override
  String get scanNotifyButton => 'Mostra l’avanzamento in una notifica';

  @override
  String get scanCancelButton => 'Annulla';

  @override
  String get scanNotificationTitle => 'Scansione delle foto';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Avanzamento della scansione';

  @override
  String get compressNotificationTitle => 'Compressione delle foto';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Avanzamento della compressione';

  @override
  String get compressCancelButton => 'Annulla';

  @override
  String get scanErrorTitle => 'Scansione interrotta';

  @override
  String get scanNoAccessBody =>
      'L’accesso alle foto è stato revocato. Non è stato eliminato nulla.';

  @override
  String get scanFailedBody =>
      'Si è verificato un errore durante la scansione. Non è stato eliminato nulla.';

  @override
  String get scanGrantAccessButton => 'Consenti di nuovo';

  @override
  String get scanProgressLabel => 'Avanzamento della scansione';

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
  String get onboardingTitle => 'Scopri perché il telefono è pieno';

  @override
  String get onboardingPermissionTitle => 'Serve l’accesso a foto e video';

  @override
  String get onboardingPermissionBody =>
      'Per misurare lo spazio e trovare i duplicati.';

  @override
  String get onboardingPrivacyTitle => 'Le foto non lasciano mai il telefono';

  @override
  String get onboardingPrivacyBody => 'Tutta l’analisi avviene sul telefono.';

  @override
  String get onboardingControlTitle => 'Decidi tu cosa eliminare';

  @override
  String get onboardingControlBody =>
      'Nulla viene eliminato senza la tua conferma.';

  @override
  String get onboardingAnalyticsTitle => 'Invia dati anonimi';

  @override
  String get onboardingAnalyticsBody =>
      'Numero di utilizzi ed errori, senza nomi di file o foto.';

  @override
  String get onboardingPolicyLink => 'Informativa sulla privacy';

  @override
  String get onboardingLater => 'Più tardi';

  @override
  String get onboardingAllow => 'Consenti l’accesso a foto e video';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi di foto duplicate · $size',
      many: '$count di gruppi di foto duplicate · $size',
      one: '$count gruppo di foto duplicate · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Risultato dell’ultima scansione';

  @override
  String suggestionTrashTitle(String size) {
    return 'Il cestino occupa $size';
  }

  @override
  String get suggestionTrashBody =>
      'Occupa ancora spazio finché non lo elimini definitivamente';

  @override
  String get neverScannedTitle => 'Nessuna scansione ancora';

  @override
  String get neverScannedBody =>
      'Scansiona per trovare foto duplicate e scatti in sequenza. Le foto non lasciano mai il dispositivo.';

  @override
  String get noDuplicatesTitle => 'Nessun duplicato trovato';

  @override
  String get noDuplicatesBody =>
      'L’ultima scansione non ha trovato foto duplicate né scatti in sequenza.';

  @override
  String get limitedAccessBanner =>
      'Hai consentito solo alcune foto. Numeri e risultati della scansione sono incompleti.';

  @override
  String get limitedAccessAllowAll => 'Consenti tutte';

  @override
  String get resultsTitle => 'Risultati della scansione';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'possono essere liberati da $count gruppi',
      many: 'possono essere liberati da $count di gruppi',
      one: 'possono essere liberati da $count gruppo',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi illeggibili saltati',
      many: '$count di elementi illeggibili saltati',
      one: '$count elemento illeggibile saltato',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto esaminate',
      many: '$count di foto esaminate',
      one: '$count foto esaminata',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filtra i gruppi';

  @override
  String get filterAll => 'Tutti';

  @override
  String get filterExact => 'Identiche al 100%';

  @override
  String get filterBurst => 'Scatti in sequenza';

  @override
  String get filterSimilar => 'Simili';

  @override
  String groupTitleExact(String size) {
    return 'Identiche al 100% · libera $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Sequenza · libera $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Simili · libera $size';
  }

  @override
  String get groupSelectLabel =>
      'Seleziona tutte le foto tranne quella da tenere';

  @override
  String get thumbKeep => 'Tieni';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, da tenere, non selezionata',
      'selected': 'Foto $position, selezionata',
      'other': 'Foto $position, non selezionata',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mostra $count foto in più',
      many: 'Mostra $count di foto in più',
      one: 'Mostra $count foto in più',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Nessuna foto duplicata trovata';

  @override
  String get resultsHomeButton => 'Torna alla Home';

  @override
  String get adLabel => 'Annuncio';

  @override
  String get resultsErrorBody =>
      'Impossibile leggere il risultato della scansione. Non è stato eliminato nulla.';

  @override
  String get resultsRescanButton => 'Scansiona di nuovo';

  @override
  String get resultsFilterEmptyExact => 'Nessun gruppo identico rimasto';

  @override
  String get resultsFilterEmptyBurst =>
      'Nessun gruppo di scatti in sequenza rimasto';

  @override
  String get resultsFilterEmptyBody => 'Gli altri gruppi ci sono ancora.';

  @override
  String get resultsShowAll => 'Mostra tutti';

  @override
  String get resultsSimilarButton => 'Trova foto simili nella libreria';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi selezionati',
      many: '$count di elementi selezionati',
      one: '$count elemento selezionato',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Trova foto simili nella libreria · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Nel cestino, $size occupano ancora spazio finché non li elimini definitivamente.';
  }

  @override
  String get similarTitle => 'Foto simili';

  @override
  String get whatIfTrashButton =>
      'Sposta nel cestino · annulla entro 30 giorni';

  @override
  String similarSummary(String groups) {
    return '$groups. Nessuna selezione per ora.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Elimina definitivamente · libera $size subito';
  }

  @override
  String get similarEmptyTitle => 'Nessuna foto simile trovata';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pulisci $count elementi',
      many: 'Pulisci $count di elementi',
      one: 'Pulisci $count elemento',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Torna ai risultati';

  @override
  String get whatIfBarLabel => 'Elementi selezionati';

  @override
  String get whatIfClose => 'Chiudi';

  @override
  String get homeNoAccessTitle => 'Nessun permesso per le foto';

  @override
  String get homeNoAccessBody =>
      'Consenti l’accesso per trovare i duplicati. Le foto non lasciano mai il telefono.';

  @override
  String get homeNoAccessButton => 'Consenti accesso';

  @override
  String get audioNotGrantedNote =>
      'Il permesso audio non è stato concesso, quindi questa parte è conteggiata in «App, sistema e altro».';

  @override
  String get viewProgressButton => 'Vedi avanzamento';

  @override
  String otherSheetTitle(String size) {
    return 'App, sistema e altro · $size';
  }

  @override
  String get otherSheetIntro =>
      'È ciò che resta dello spazio usato dopo aver tolto foto, video e audio. Comprende:';

  @override
  String get otherSheetApps => 'App e relativi dati';

  @override
  String get otherSheetSystem => 'Il sistema operativo';

  @override
  String get otherSheetFiles => 'Documenti e altri file';

  @override
  String get otherSheetNoListing =>
      'KeepSift non chiede il permesso di elencare questa parte.';

  @override
  String get otherSheetLimitedWarning =>
      'Questa parte include ancora foto e audio che l’app non può vedere.';

  @override
  String get otherSheetPhotosWarning =>
      'Questa parte include ancora foto e video che l’app non può vedere.';

  @override
  String get otherSheetAudioWarning =>
      'Questa parte include ancora audio che l’app non può vedere.';

  @override
  String get otherSheetGotIt => 'Ho capito';

  @override
  String compareTitle(int position, int total) {
    return 'Confronta · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Foto precedente';

  @override
  String get compareNext => 'Foto successiva';

  @override
  String get compareErrorTitle => 'Impossibile aprire la foto';

  @override
  String get compareErrorBody =>
      'Il file potrebbe essere stato eliminato o danneggiato.';

  @override
  String get compareBack => 'Indietro';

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
      other: '$count foto',
      many: '$count di foto',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Gruppo di foto';

  @override
  String get groupKeepThis => 'Tieni questa foto';

  @override
  String groupSelectPhoto(int position) {
    return 'Seleziona foto $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Vedi foto $position, da tenere',
      'other': 'Vedi foto $position',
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
  String get groupEmptyTitle => 'Questo gruppo non esiste più';

  @override
  String get groupEmptyBody =>
      'Le foto sono state eliminate o modificate altrove.';

  @override
  String get groupEmptyButton => 'Torna ai risultati';

  @override
  String get groupErrorTitle => 'Impossibile leggere questo gruppo';

  @override
  String get groupErrorBody => 'Non è stato eliminato nulla.';

  @override
  String get compareKeepLower => 'Tieni invece la foto in basso';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi spostati nel cestino',
      many: '$count di elementi spostati nel cestino',
      one: '$count elemento spostato nel cestino',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Lo spazio non si libera finché non svuoti il cestino, o al massimo dopo 30 giorni.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementi spostati, ',
      many: '$done di elementi spostati, ',
      one: '$done elemento spostato, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'ne restano $left',
      many: 'ne restano $left',
      one: 'ne resta $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementi non sono stati spostati e sono ancora al loro posto.',
      many:
          '$count di elementi non sono stati spostati e sono ancora al loro posto.',
      one: '$count elemento non è stato spostato ed è ancora al suo posto.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Liberato subito';

  @override
  String get cleanupHeldInTrash => 'Occupato nel cestino';

  @override
  String get cleanupEmptyTrashButton => 'Svuota il cestino';

  @override
  String get cleanupUndoButton => 'Annulla';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Riprova $count elementi',
      many: 'Riprova $count di elementi',
      one: 'Riprova $count elemento',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Fine';

  @override
  String get cleanupTrashing => 'Spostamento nel cestino';

  @override
  String get cleanupTrashFailed =>
      'Nessun elemento spostato nel cestino. Riprova.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi eliminati definitivamente',
      many: '$count di elementi eliminati definitivamente',
      one: '$count elemento eliminato definitivamente',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free liberi su $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementi eliminati, ',
      many: '$done di elementi eliminati, ',
      one: '$done elemento eliminato, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'ne restano $left',
      many: 'ne restano $left',
      one: 'ne resta $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count elementi non sono stati eliminati e sono ancora al loro posto.',
      many:
          '$count di elementi non sono stati eliminati e sono ancora al loro posto.',
      one: '$count elemento non è stato eliminato ed è ancora al suo posto.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Eliminazione';

  @override
  String get cleanupDeleteFailed =>
      'Errore durante l’eliminazione. Scansiona di nuovo per aggiornare l’elenco.';

  @override
  String get cleanupRestoring => 'Ripristino';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi ripristinati',
      many: '$count di elementi ripristinati',
      one: '$count elemento ripristinato',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done elementi ripristinati, ',
      many: '$done di elementi ripristinati, ',
      one: '$done elemento ripristinato, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left ancora nel cestino',
      many: '$left ancora nel cestino',
      one: '$left ancora nel cestino',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Impossibile ripristinare. Gli elementi sono ancora nel cestino.';

  @override
  String get trashHeldNote =>
      'nel cestino, occupano ancora spazio. Il sistema li elimina definitivamente entro 30 giorni al massimo.';

  @override
  String get historyTitle => 'Cronologia pulizia';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ancora $days giorni',
      many: 'ancora $days di giorni',
      one: 'ancora $days giorno',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'Il cestino è vuoto';

  @override
  String get trashEmptyBody =>
      'Gli elementi spostati qui si possono ripristinare per 30 giorni.';

  @override
  String get trashErrorTitle => 'Impossibile leggere il cestino';

  @override
  String get trashErrorBody => 'Non è cambiato nulla.';

  @override
  String get trashNoAccessTitle => 'Accesso a foto e video non consentito';

  @override
  String get trashNoAccessBody =>
      'Consenti l’accesso per vedere cosa c’è nel cestino e quanto spazio occupa.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'In ordine di dimensione, dal più grande.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Seleziona $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Ancora nessuna foto';

  @override
  String get categoryEmptyPhotosBody =>
      'Le foto di questo telefono compariranno qui.';

  @override
  String get categoryEmptyVideosTitle => 'Ancora nessun video';

  @override
  String get categoryEmptyVideosBody =>
      'I video di questo telefono compariranno qui.';

  @override
  String get categoryErrorTitle => 'Impossibile leggere l’elenco';

  @override
  String get categoryErrorBody => 'Riprova tra un momento.';

  @override
  String get categoryMoreFailed => 'Impossibile caricarne altri';

  @override
  String get categoryOpenFailed => 'Nessuna app può aprire questo file.';

  @override
  String get categoryNoAccessBody =>
      'Consenti l’accesso per elencare foto e video per dimensione.';

  @override
  String get categoryAudioNoAccessTitle => 'Accesso all’audio non consentito';

  @override
  String get categoryAudioNoAccessBody =>
      'Serve solo per questo elenco. Il resto dell’app funziona come sempre.';

  @override
  String get categoryEmptyAudioTitle => 'Ancora nessun file audio';

  @override
  String get categoryEmptyAudioBody =>
      'I file audio di questo telefono compariranno qui.';

  @override
  String get categoryItemAudio => 'File audio';

  @override
  String get trashSelectAll => 'Seleziona tutto';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi selezionati',
      many: '$count di elementi selezionati',
      one: '$count elemento selezionato',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Elementi selezionati';

  @override
  String get trashRestoreButton => 'Ripristina';

  @override
  String get trashActionsButton => 'Elimina o ripristina';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi eliminati definitivamente',
      many: '$count di elementi eliminati definitivamente',
      one: '$count elemento eliminato definitivamente',
    );
    return '$_temp0 · $size liberati';
  }

  @override
  String get trashDeleteFailed =>
      'Impossibile eliminare. L’elenco è stato riletto.';

  @override
  String get historyFreedNote =>
      'liberati con l’eliminazione definitiva. Lo spostamento nel cestino non conta.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size liberati';
  }

  @override
  String get historyEmptyTitle => 'Ancora nessuna pulizia';

  @override
  String get historyEmptyBody =>
      'Ogni eliminazione o ripristino viene registrato qui.';

  @override
  String get historyErrorTitle => 'Impossibile leggere la cronologia';

  @override
  String get historyErrorBody => 'Le tue foto non sono state toccate.';

  @override
  String get settingsPolicyOffline =>
      'Nessuna rete, quindi l’informativa sulla privacy non si apre.';

  @override
  String get settingsAdChoices => 'Scelte sulla privacy degli annunci';

  @override
  String get settingsAdChoicesOffline =>
      'Nessuna rete, quindi le scelte sulla privacy degli annunci non si aprono.';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageSystem => 'Predefinita di sistema';

  @override
  String get translationReportTitle => 'Segnala un errore di traduzione';

  @override
  String get translationReportSubject => 'Errore di traduzione in KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Schermata:\n\nTesto sbagliato:\n\nTesto migliore:\n\n---\nLingua dell’app: $language\nVersione dell’app: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Un solo acquisto, nessun abbonamento.';

  @override
  String get proColFeature => 'Funzione';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Incluso';

  @override
  String get proFeatureAnalysis => 'Analisi dello spazio, What-if, motivi';

  @override
  String get proFeatureDuplicates => 'Foto duplicate e scatti in sequenza';

  @override
  String get proFeatureSimilar => 'Foto simili in tutta la libreria';

  @override
  String get proFeatureAds => 'Annunci';

  @override
  String get proNotIncluded => 'Non incluso';

  @override
  String get proAdsFree => 'Sì';

  @override
  String get proAdsPro => 'No';

  @override
  String proBuyButton(String price) {
    return 'Acquisto unico · $price';
  }

  @override
  String get proPriceLoading => 'Recupero del prezzo…';

  @override
  String get proPriceError =>
      'Impossibile ottenere il prezzo. Controlla la connessione di rete.';

  @override
  String get proPending =>
      'Acquisto in sospeso. Pro si attiva quando Google Play conferma.';

  @override
  String get proNotFound => 'Nessun acquisto trovato su questo account.';

  @override
  String get proRestoreFailed => 'Impossibile contattare Google Play. Riprova.';

  @override
  String get proBuyFailed => 'Impossibile completare l’acquisto. Riprova.';

  @override
  String get proSuccessTitle => 'KeepSift Pro è attivo';

  @override
  String get proSuccessBody => 'Gli annunci sono disattivati.';

  @override
  String get proContinue => 'Continua';

  @override
  String get proRestoreButton => 'Ripristina acquisto';

  @override
  String get proClose => 'Chiudi';

  @override
  String get settingsProSubtitle => 'Senza annunci, acquisto unico';

  @override
  String get settingsProOwned => 'Attivato. Senza annunci.';

  @override
  String get settingsProPending => 'In attesa della conferma di Google Play';

  @override
  String get proRestoredSnack => 'Pro ripristinato';

  @override
  String get settingsSensitivityTitle => 'Sensibilità delle foto simili';

  @override
  String get settingsSensitivityBody => 'Più rigoroso, meno errori.';

  @override
  String get settingsSensitivityLabel => 'Sensibilità';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Comprimi foto';

  @override
  String get compressLevelLabel => 'Livello di compressione';

  @override
  String get compressLevelSafe => 'Sicuro';

  @override
  String get compressLevelBalanced => 'Bilanciato';

  @override
  String get compressLevelMax => 'Massimo';

  @override
  String get compressDescSafe =>
      'Mantiene la risoluzione piena, la data e i dettagli di ogni foto.';

  @override
  String get compressDescBalanced =>
      'Riduce le dimensioni in modo moderato e mantiene la data e i dettagli di ogni foto.';

  @override
  String get compressDescMax =>
      'Crea i file più piccoli e mantiene la data e i dettagli di ogni foto. I dettagli fini possono sfumare.';

  @override
  String get compressFilterLabel => 'Stato di compressione';

  @override
  String get compressFilterNot => 'Non compresse';

  @override
  String get compressFilterDone => 'Compresse';

  @override
  String get compressDoneNote =>
      'Comprende gli originali compressi e le loro copie. Non si possono comprimere di nuovo.';

  @override
  String get compressBadge => 'Compressa';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, compressa';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → circa $after';
  }

  @override
  String get compressKept => 'Le foto originali restano intatte.';

  @override
  String get compressPick => 'Scegli le foto per vedere la stima.';

  @override
  String get compressEstimating => 'Compressione di alcune foto per la stima…';

  @override
  String get compressEstimateFailed => 'Impossibile stimare il risparmio.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Comprimi $count foto',
      many: 'Comprimi $count foto',
      one: 'Comprimi $count foto',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'È in corso una scansione. Potrai comprimere quando finisce.';

  @override
  String get compressNoLocation =>
      'Le copie compresse non manterranno il luogo dello scatto, perché la lettura della posizione nelle foto non è consentita.';

  @override
  String get compressAllow => 'Consenti';

  @override
  String get compressEmptyTitle => 'Nessuna foto da comprimere';

  @override
  String get compressEmptyBody =>
      'Le foto sono già piccole o l’accesso non è consentito.';

  @override
  String get compressAllDoneTitle => 'Nessuna foto da comprimere';

  @override
  String get compressAllDoneBody => 'Le foto compresse sono in Compresse.';

  @override
  String get compressViewDone => 'Vedi foto compresse';

  @override
  String get compressErrorTitle => 'Impossibile leggere le foto';

  @override
  String get compressErrorBody => 'Nessun file è stato creato o eliminato.';

  @override
  String get compressBusy =>
      'È in corso una scansione. Riprova quando finisce.';

  @override
  String get compressStartFailed =>
      'Impossibile avviare la compressione. Riprova.';

  @override
  String get compressRunTitle => 'Compressione in corso';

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
  String get compressPreparing => 'Preparazione';

  @override
  String get compressProgressLabel => 'Avanzamento della compressione';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count copie compresse create',
      many: '$count di copie compresse create',
      one: '$count copia compressa creata',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Salvate in Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done foto compresse, ',
      many: '$done di foto compresse, ',
      one: '$done foto compressa, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped saltate',
      many: '$skipped saltate',
      one: '$skipped saltata',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossibile leggere $count foto.',
      many: 'Impossibile leggere $count di foto.',
      one: 'Impossibile leggere $count foto.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foto sono già abbastanza piccole; comprimere non fa risparmiare altro.',
      many:
          '$count di foto sono già abbastanza piccole; comprimere non fa risparmiare altro.',
      one:
          '$count foto è già abbastanza piccola; comprimere non fa risparmiare altro.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Interrotta dopo $count foto',
      many: 'Interrotta dopo $count di foto',
      one: 'Interrotta dopo $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spazio esaurito dopo $count foto',
      many: 'Spazio esaurito dopo $count di foto',
      one: 'Spazio esaurito dopo $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le $count copie create vengono conservate.',
      many: 'Le $count di copie create vengono conservate.',
      one: 'La copia creata viene conservata.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Sposta gli originali nel cestino, poi eliminali definitivamente per liberare spazio.';

  @override
  String get compressResultNoAccess => 'L’accesso alle foto è stato revocato.';

  @override
  String get compressResultFailed =>
      'Si è verificato un errore durante la compressione.';

  @override
  String get compressResultOriginals => 'Originali, intatti';

  @override
  String get compressResultCopies => 'Nuove copie';

  @override
  String compressResultExtra(String size) {
    return 'Il telefono ora usa $size in più. Lo spazio cala solo quando gli originali sono eliminati definitivamente.';
  }

  @override
  String get compressTrashOriginalsButton => 'Sposta originali nel cestino';

  @override
  String get compressKeepOriginalsButton => 'Tieni gli originali';

  @override
  String get compressCopiesGone =>
      'Le copie compresse mancano o sono cambiate, quindi gli originali restano.';

  @override
  String get compressNoSpaceTitle => 'Spazio insufficiente per le copie';

  @override
  String get compressNoSpaceBody =>
      'Gli originali restano intatti. Libera un po’ di spazio, poi riprova.';

  @override
  String get compressFailedTitle => 'Impossibile comprimere le foto';

  @override
  String get compressFailedBody =>
      'Gli originali restano intatti. Non è stata creata nessuna copia.';

  @override
  String get compressNoAccessBody =>
      'L’accesso alle foto è stato revocato. Gli originali restano intatti.';

  @override
  String get compressAllSmallTitle => 'Le foto sono già abbastanza piccole';

  @override
  String get compressAllSmallBody =>
      'La compressione non farebbe risparmiare spazio: nessuna copia creata. Gli originali restano intatti.';

  @override
  String get homeToolsTitle => 'Strumenti';

  @override
  String get proFeatureCompress => 'Comprimi le foto per risparmiare spazio';
}
