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
  String get scanBackgroundNotify =>
      'Puoi lasciare questa schermata. La scansione continua e compare in una notifica.';

  @override
  String get scanBackground =>
      'Puoi lasciare questa schermata. La scansione continua.';

  @override
  String get scanNotifyButton => 'Mostra l\'avanzamento in una notifica';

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
  String get scanErrorTitle => 'Scansione interrotta';

  @override
  String get scanNoAccessBody =>
      'L\'accesso alle foto è stato revocato. Non è stato eliminato nulla.';

  @override
  String get scanFailedBody =>
      'Si è verificato un errore durante la scansione. Non è stato eliminato nulla.';

  @override
  String get scanGrantAccessButton => 'Riconsenti l\'accesso';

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
  String get onboardingPermissionTitle => 'Serve l\'accesso a foto e video';

  @override
  String get onboardingPermissionBody =>
      'Per misurare lo spazio e trovare i duplicati.';

  @override
  String get onboardingPrivacyTitle => 'Le foto non lasciano mai il telefono';

  @override
  String get onboardingPrivacyBody => 'Tutta l\'analisi avviene sul telefono.';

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
  String get onboardingAllow => 'Consenti l\'accesso a foto e video';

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
  String get suggestionDuplicatesBody => 'Risultato dell\'ultima scansione';

  @override
  String get neverScannedTitle => 'Nessuna scansione ancora';

  @override
  String get neverScannedBody =>
      'Scansiona per trovare foto duplicate e scatti in sequenza. Le foto non lasciano mai il dispositivo.';

  @override
  String get noDuplicatesTitle => 'Nessun duplicato trovato';

  @override
  String get noDuplicatesBody =>
      'L\'ultima scansione non ha trovato foto duplicate né scatti in sequenza.';

  @override
  String get limitedAccessBanner =>
      'Hai consentito solo alcune foto. Numeri e risultati della scansione sono incompleti.';

  @override
  String get limitedAccessAllowAll => 'Consenti tutte';

  @override
  String get homeNoAccessTitle => 'Nessun permesso per le foto';

  @override
  String get homeNoAccessBody =>
      'Consenti l\'accesso per trovare i duplicati. Le foto non lasciano mai il telefono.';

  @override
  String get homeNoAccessButton => 'Consenti accesso';

  @override
  String get audioNotGrantedNote =>
      'Il permesso audio non è stato concesso, quindi questa parte è conteggiata in «App, sistema e altro».';

  @override
  String get viewProgressButton => 'Vedi avanzamento';
}
