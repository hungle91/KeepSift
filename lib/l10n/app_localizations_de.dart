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

  @override
  String get scanTitle => 'Wird gescannt';

  @override
  String get scanPreparing => 'Wird vorbereitet';

  @override
  String get scanStageIndexing => 'Bibliothek indizieren';

  @override
  String get scanStageQuickHash => 'Inhalte vergleichen';

  @override
  String get scanStageFullHash => 'Identische Fotos bestätigen';

  @override
  String get scanStageBurst => 'Serienbilder suchen';

  @override
  String get scanStageAnalyze => 'Jedes Foto analysieren';

  @override
  String get scanStageCompare => 'Gesamte Bibliothek vergleichen';

  @override
  String get scanBackgroundNotify =>
      'Du kannst den Bildschirm verlassen. Der Scan läuft weiter, auch in der Benachrichtigung.';

  @override
  String get scanBackground =>
      'Du kannst den Bildschirm verlassen. Der Scan läuft weiter.';

  @override
  String get scanNotifyButton => 'Fortschritt in Benachrichtigung zeigen';

  @override
  String get scanCancelButton => 'Abbrechen';

  @override
  String get scanNotificationTitle => 'Fotos werden gescannt';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Scan-Fortschritt';

  @override
  String get compressNotificationTitle => 'Fotos werden komprimiert';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Komprimierungsfortschritt';

  @override
  String get compressCancelButton => 'Abbrechen';

  @override
  String get scanErrorTitle => 'Scan gestoppt';

  @override
  String get scanNoAccessBody =>
      'Der Zugriff auf Fotos wurde entzogen. Es wurde nichts gelöscht.';

  @override
  String get scanFailedBody =>
      'Beim Scan ist ein Fehler aufgetreten. Es wurde nichts gelöscht.';

  @override
  String get scanGrantAccessButton => 'Zugriff erneut erlauben';

  @override
  String get scanProgressLabel => 'Scan-Fortschritt';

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
  String get onboardingTitle => 'Sieh, warum dein Handy voll ist';

  @override
  String get onboardingPermissionTitle => 'Zugriff auf Fotos und Videos nötig';

  @override
  String get onboardingPermissionBody =>
      'Um Speicher zu messen und Duplikate zu finden.';

  @override
  String get onboardingPrivacyTitle => 'Fotos verlassen dein Handy nie';

  @override
  String get onboardingPrivacyBody =>
      'Die gesamte Analyse läuft auf dem Handy.';

  @override
  String get onboardingControlTitle => 'Du entscheidest, was gelöscht wird';

  @override
  String get onboardingControlBody =>
      'Nichts wird ohne deine Bestätigung gelöscht.';

  @override
  String get onboardingAnalyticsTitle => 'Anonyme Daten senden';

  @override
  String get onboardingAnalyticsBody =>
      'Nutzungszahlen und Fehler, keine Dateinamen oder Fotos.';

  @override
  String get onboardingPolicyLink => 'Datenschutzerklärung';

  @override
  String get onboardingLater => 'Später';

  @override
  String get onboardingAllow => 'Zugriff auf Fotos und Videos erlauben';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gruppen doppelter Fotos · $size',
      one: '$count Gruppe doppelter Fotos · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Ergebnis des letzten Scans';

  @override
  String suggestionTrashTitle(String size) {
    return 'Papierkorb belegt $size';
  }

  @override
  String get suggestionTrashBody =>
      'Belegt weiterhin Speicher, bis du alles endgültig löschst';

  @override
  String get neverScannedTitle => 'Noch nicht gescannt';

  @override
  String get neverScannedBody =>
      'Scanne, um doppelte Fotos und Serienbilder zu finden. Fotos verlassen dein Gerät nie.';

  @override
  String get noDuplicatesTitle => 'Keine Duplikate gefunden';

  @override
  String get noDuplicatesBody =>
      'Der letzte Scan hat keine doppelten Fotos oder Serienbilder gefunden.';

  @override
  String get limitedAccessBanner =>
      'Du hast nur einige Fotos erlaubt. Zahlen und Scan-Ergebnisse sind unvollständig.';

  @override
  String get limitedAccessAllowAll => 'Alle erlauben';

  @override
  String get resultsTitle => 'Scan-Ergebnis';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'können aus $count Gruppen freigegeben werden',
      one: 'können aus $count Gruppe freigegeben werden',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht lesbare Elemente übersprungen',
      one: '$count nicht lesbares Element übersprungen',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos angesehen',
      one: '$count Foto angesehen',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Gruppen filtern';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterExact => '100 % identisch';

  @override
  String get filterBurst => 'Serienbilder';

  @override
  String get filterSimilar => 'Ähnlich';

  @override
  String groupTitleExact(String size) {
    return '100 % identisch · gibt $size frei';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Serienbilder · gibt $size frei';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Ähnlich · gibt $size frei';
  }

  @override
  String get groupSelectLabel => 'Alle Fotos außer dem behaltenen auswählen';

  @override
  String get thumbKeep => 'Behalten';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, behalten, nicht ausgewählt',
      'selected': 'Foto $position, ausgewählt',
      'other': 'Foto $position, nicht ausgewählt',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Fotos anzeigen',
      one: '$count weiteres Foto anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Keine doppelten Fotos gefunden';

  @override
  String get resultsHomeButton => 'Zurück zum Start';

  @override
  String get adLabel => 'Anzeige';

  @override
  String get resultsErrorBody =>
      'Das Scan-Ergebnis konnte nicht gelesen werden. Es wurde nichts gelöscht.';

  @override
  String get resultsRescanButton => 'Erneut scannen';

  @override
  String get resultsFilterEmptyExact => 'Keine identischen Gruppen mehr';

  @override
  String get resultsFilterEmptyBurst => 'Keine Serienbild-Gruppen mehr';

  @override
  String get resultsFilterEmptyBody => 'Die anderen Gruppen sind noch da.';

  @override
  String get resultsShowAll => 'Alle anzeigen';

  @override
  String get resultsSimilarButton => 'Ähnliche Fotos in der Bibliothek finden';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente ausgewählt',
      one: '$count Element ausgewählt',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Ähnliche Fotos in der Bibliothek finden · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Im Papierkorb belegen $size weiterhin Speicher, bis du sie endgültig löschst.';
  }

  @override
  String get similarTitle => 'Ähnliche Fotos';

  @override
  String get whatIfTrashButton =>
      'In den Papierkorb · 30 Tage rückgängig machbar';

  @override
  String similarSummary(String groups) {
    return '$groups. Noch nichts ausgewählt.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Endgültig löschen · $size sofort frei';
  }

  @override
  String get similarEmptyTitle => 'Keine ähnlichen Fotos gefunden';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente bereinigen',
      one: '$count Element bereinigen',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Zu den Ergebnissen';

  @override
  String get whatIfBarLabel => 'Ausgewählte Elemente';

  @override
  String get whatIfClose => 'Schließen';

  @override
  String get homeNoAccessTitle => 'Kein Zugriff auf Fotos';

  @override
  String get homeNoAccessBody =>
      'Erlaube den Zugriff, um Duplikate zu finden. Fotos verlassen dein Gerät nie.';

  @override
  String get homeNoAccessButton => 'Zugriff erlauben';

  @override
  String get audioNotGrantedNote =>
      'Der Audiozugriff ist nicht erlaubt, deshalb zählt dieser Teil zu „Apps, System und Sonstiges“.';

  @override
  String get viewProgressButton => 'Fortschritt ansehen';

  @override
  String otherSheetTitle(String size) {
    return 'Apps, System und Sonstiges · $size';
  }

  @override
  String get otherSheetIntro =>
      'Das ist der Rest des belegten Speichers, nachdem Fotos, Videos und Audio abgezogen sind. Er enthält:';

  @override
  String get otherSheetApps => 'Apps und ihre Daten';

  @override
  String get otherSheetSystem => 'Das Betriebssystem';

  @override
  String get otherSheetFiles => 'Dokumente und andere Dateien';

  @override
  String get otherSheetNoListing =>
      'KeepSift fragt nicht nach Erlaubnis, diesen Teil aufzulisten.';

  @override
  String get otherSheetLimitedWarning =>
      'Dieser Teil enthält noch Fotos und Audio, die die App nicht sehen darf.';

  @override
  String get otherSheetPhotosWarning =>
      'Dieser Teil enthält noch Fotos und Videos, die die App nicht sehen darf.';

  @override
  String get otherSheetAudioWarning =>
      'Dieser Teil enthält noch Audio, das die App nicht sehen darf.';

  @override
  String get otherSheetGotIt => 'Verstanden';

  @override
  String compareTitle(int position, int total) {
    return 'Vergleich · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Vorheriges Foto';

  @override
  String get compareNext => 'Nächstes Foto';

  @override
  String get compareErrorTitle => 'Foto lässt sich nicht öffnen';

  @override
  String get compareErrorBody =>
      'Die Datei wurde evtl. gelöscht oder ist beschädigt.';

  @override
  String get compareBack => 'Zurück';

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
      other: '$count Fotos',
      one: '$count Foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Fotogruppe';

  @override
  String get groupKeepThis => 'Dieses Foto behalten';

  @override
  String groupSelectPhoto(int position) {
    return 'Foto $position auswählen';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position ansehen, behalten',
      'other': 'Foto $position ansehen',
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
  String get groupEmptyTitle => 'Diese Gruppe gibt es nicht mehr';

  @override
  String get groupEmptyBody =>
      'Die Fotos wurden gelöscht oder anderswo geändert.';

  @override
  String get groupEmptyButton => 'Zurück zu den Ergebnissen';

  @override
  String get groupErrorTitle => 'Gruppe nicht lesbar';

  @override
  String get groupErrorBody => 'Es wurde nichts gelöscht.';

  @override
  String get compareKeepLower => 'Stattdessen das untere Foto behalten';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente in den Papierkorb verschoben',
      one: '$count Element in den Papierkorb verschoben',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Es wird erst Speicher frei, wenn du den Papierkorb leerst, spätestens nach 30 Tagen.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done Elemente verschoben, ',
      one: '$done Element verschoben, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left übrig',
      one: '$left übrig',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Elemente konnten nicht verschoben werden und sind noch am alten Ort.',
      one:
          '$count Element konnte nicht verschoben werden und ist noch am alten Ort.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Sofort frei';

  @override
  String get cleanupHeldInTrash => 'Im Papierkorb belegt';

  @override
  String get cleanupEmptyTrashButton => 'Papierkorb leeren';

  @override
  String get cleanupUndoButton => 'Rückgängig';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente erneut versuchen',
      one: '$count Element erneut versuchen',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Fertig';

  @override
  String get cleanupTrashing => 'Wird in den Papierkorb verschoben';

  @override
  String get cleanupTrashFailed =>
      'Es wurde nichts in den Papierkorb verschoben. Versuche es noch einmal.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente endgültig gelöscht',
      one: '$count Element endgültig gelöscht',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free von $total frei.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done Elemente gelöscht, ',
      one: '$done Element gelöscht, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left übrig',
      one: '$left übrig',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Elemente konnten nicht gelöscht werden und sind noch am alten Ort.',
      one:
          '$count Element konnte nicht gelöscht werden und ist noch am alten Ort.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Wird gelöscht';

  @override
  String get cleanupDeleteFailed =>
      'Fehler beim Löschen. Scanne erneut, um die Liste zu aktualisieren.';

  @override
  String get cleanupRestoring => 'Wird wiederhergestellt';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente wiederhergestellt',
      one: '$count Element wiederhergestellt',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done Elemente wiederhergestellt, ',
      one: '$done Element wiederhergestellt, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left noch im Papierkorb',
      one: '$left noch im Papierkorb',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Wiederherstellen fehlgeschlagen. Die Elemente sind noch im Papierkorb.';

  @override
  String get trashHeldNote =>
      'im Papierkorb, belegt weiterhin Speicher. Das System löscht es nach spätestens 30 Tagen endgültig.';

  @override
  String get historyTitle => 'Bereinigungsverlauf';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch $days Tag',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'Der Papierkorb ist leer';

  @override
  String get trashEmptyBody =>
      'Was du hierher verschiebst, kannst du 30 Tage lang wiederherstellen.';

  @override
  String get trashErrorTitle => 'Papierkorb konnte nicht gelesen werden';

  @override
  String get trashErrorBody => 'Es wurde nichts geändert.';

  @override
  String get trashNoAccessTitle => 'Kein Zugriff auf Fotos und Videos';

  @override
  String get trashNoAccessBody =>
      'Erlaube den Zugriff, um den Inhalt des Papierkorbs und seinen Speicherplatz zu sehen.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Nach Größe sortiert, die größten zuerst.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name auswählen';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Noch keine Fotos';

  @override
  String get categoryEmptyPhotosBody =>
      'Fotos auf diesem Telefon erscheinen hier.';

  @override
  String get categoryEmptyVideosTitle => 'Noch keine Videos';

  @override
  String get categoryEmptyVideosBody =>
      'Videos auf diesem Telefon erscheinen hier.';

  @override
  String get categoryErrorTitle => 'Liste konnte nicht gelesen werden';

  @override
  String get categoryErrorBody => 'Versuche es gleich noch einmal.';

  @override
  String get categoryMoreFailed => 'Weitere konnten nicht geladen werden';

  @override
  String get categoryOpenFailed => 'Keine App kann diese Datei öffnen.';

  @override
  String get categoryNoAccessBody =>
      'Erlaube den Zugriff, um deine Fotos und Videos nach Größe aufzulisten.';

  @override
  String get categoryAudioNoAccessTitle => 'Kein Zugriff auf Audio';

  @override
  String get categoryAudioNoAccessBody =>
      'Nur für diese Liste. Der Rest der App funktioniert wie gewohnt.';

  @override
  String get categoryEmptyAudioTitle => 'Noch keine Audiodateien';

  @override
  String get categoryEmptyAudioBody =>
      'Audiodateien auf diesem Telefon erscheinen hier.';

  @override
  String get categoryItemAudio => 'Audiodatei';

  @override
  String get trashSelectAll => 'Alle auswählen';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente ausgewählt',
      one: '$count Element ausgewählt',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Ausgewählte Elemente';

  @override
  String get trashRestoreButton => 'Wiederherstellen';

  @override
  String get trashActionsButton => 'Löschen oder wiederherstellen';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente endgültig gelöscht',
      one: '$count Element endgültig gelöscht',
    );
    return '$_temp0 · $size freigegeben';
  }

  @override
  String get trashDeleteFailed =>
      'Löschen fehlgeschlagen. Die Liste wurde neu geladen.';

  @override
  String get historyFreedNote =>
      'durch endgültiges Löschen freigegeben. Das Verschieben in den Papierkorb zählt nicht.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size freigegeben';
  }

  @override
  String get historyEmptyTitle => 'Noch nichts bereinigt';

  @override
  String get historyEmptyBody =>
      'Jedes Löschen und Wiederherstellen wird hier festgehalten.';

  @override
  String get historyErrorTitle => 'Verlauf konnte nicht gelesen werden';

  @override
  String get historyErrorBody => 'Deine Fotos sind nicht betroffen.';

  @override
  String get settingsPolicyOffline =>
      'Kein Netz, daher lässt sich die Datenschutzerklärung nicht öffnen.';

  @override
  String get settingsAdChoices => 'Datenschutzoptionen für Werbung';

  @override
  String get settingsAdChoicesOffline =>
      'Kein Netz, daher lassen sich die Datenschutzoptionen für Werbung nicht öffnen.';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get translationReportTitle => 'Übersetzungsfehler melden';

  @override
  String get translationReportSubject => 'KeepSift-Übersetzungsfehler';

  @override
  String translationReportBody(String language, String version) {
    return 'Bildschirm:\n\nFalscher Text:\n\nBesserer Text:\n\n---\nApp-Sprache: $language\nApp-Version: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Einmal kaufen, kein Abo.';

  @override
  String get proColFeature => 'Funktion';

  @override
  String get proColFree => 'Gratis';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Enthalten';

  @override
  String get proFeatureAnalysis => 'Speicheranalyse, What-if, Gründe';

  @override
  String get proFeatureDuplicates => 'Doppelte Fotos und Serienbilder';

  @override
  String get proFeatureSimilar => 'Ähnliche Fotos in der ganzen Bibliothek';

  @override
  String get proFeatureAds => 'Werbung';

  @override
  String get proNotIncluded => 'Nicht enthalten';

  @override
  String get proAdsFree => 'Ja';

  @override
  String get proAdsPro => 'Nein';

  @override
  String proBuyButton(String price) {
    return 'Einmalig kaufen · $price';
  }

  @override
  String get proPriceLoading => 'Preis wird geladen …';

  @override
  String get proPriceError =>
      'Preis nicht abrufbar. Prüfe deine Netzwerkverbindung.';

  @override
  String get proPending =>
      'Kauf ausstehend. Pro wird aktiv, sobald Google Play bestätigt.';

  @override
  String get proNotFound => 'Auf diesem Konto wurde kein Kauf gefunden.';

  @override
  String get proRestoreFailed =>
      'Google Play ist nicht erreichbar. Versuche es erneut.';

  @override
  String get proBuyFailed => 'Der Kauf ist fehlgeschlagen. Versuche es erneut.';

  @override
  String get proSuccessTitle => 'KeepSift Pro ist aktiv';

  @override
  String get proSuccessBody => 'Werbung ist ausgeschaltet.';

  @override
  String get proContinue => 'Weiter';

  @override
  String get proRestoreButton => 'Kauf wiederherstellen';

  @override
  String get proClose => 'Schließen';

  @override
  String get settingsProSubtitle => 'Keine Werbung, Einmalkauf';

  @override
  String get settingsProOwned => 'Freigeschaltet. Keine Werbung.';

  @override
  String get settingsProPending => 'Warte auf Bestätigung von Google Play';

  @override
  String get proRestoredSnack => 'Pro wiederhergestellt';

  @override
  String get settingsSensitivityTitle => 'Empfindlichkeit für ähnliche Fotos';

  @override
  String get settingsSensitivityBody =>
      'Strenger heißt weniger Verwechslungen.';

  @override
  String get settingsSensitivityLabel => 'Empfindlichkeit';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Fotos komprimieren';

  @override
  String get compressLevelLabel => 'Komprimierungsstufe';

  @override
  String get compressLevelSafe => 'Sicher';

  @override
  String get compressLevelBalanced => 'Ausgewogen';

  @override
  String get compressLevelMax => 'Maximal';

  @override
  String get compressDescSafe =>
      'Behält Auflösung, Datum und Details jedes Fotos bei.';

  @override
  String get compressDescBalanced =>
      'Verkleinert moderat und behält Datum und Details jedes Fotos bei.';

  @override
  String get compressDescMax =>
      'Erzeugt die kleinsten Dateien und behält Datum und Details jedes Fotos bei. Feine Details können weicher werden.';

  @override
  String get compressFilterLabel => 'Komprimierungsstatus';

  @override
  String get compressFilterNot => 'Nicht komprimiert';

  @override
  String get compressFilterDone => 'Komprimiert';

  @override
  String get compressDoneNote =>
      'Enthält komprimierte Originale und ihre Kopien. Sie lassen sich nicht erneut komprimieren.';

  @override
  String get compressBadge => 'Komprimiert';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, komprimiert';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → etwa $after';
  }

  @override
  String get compressKept => 'Deine Originalfotos bleiben unverändert.';

  @override
  String get compressPick => 'Wähle Fotos, um die Schätzung zu sehen.';

  @override
  String get compressEstimating =>
      'Einige Fotos werden zur Schätzung komprimiert…';

  @override
  String get compressEstimateFailed =>
      'Die Ersparnis konnte nicht geschätzt werden.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos komprimieren',
      one: '$count Foto komprimieren',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Ein Scan läuft. Du kannst danach komprimieren.';

  @override
  String get compressNoLocation =>
      'Komprimierte Kopien behalten den Aufnahmeort nicht, weil das Lesen des Standorts in Fotos nicht erlaubt ist.';

  @override
  String get compressAllow => 'Erlauben';

  @override
  String get compressEmptyTitle => 'Keine Fotos zum Komprimieren';

  @override
  String get compressEmptyBody =>
      'Deine Fotos sind schon klein oder der Zugriff ist nicht erlaubt.';

  @override
  String get compressAllDoneTitle => 'Keine Fotos mehr zu komprimieren';

  @override
  String get compressAllDoneBody =>
      'Komprimierte Fotos findest du unter Komprimiert.';

  @override
  String get compressViewDone => 'Komprimierte Fotos ansehen';

  @override
  String get compressErrorTitle => 'Fotos konnten nicht gelesen werden';

  @override
  String get compressErrorBody =>
      'Es wurde keine Datei erstellt oder gelöscht.';

  @override
  String get compressBusy =>
      'Ein Scan läuft. Versuche es nach dem Scan erneut.';

  @override
  String get compressStartFailed =>
      'Das Komprimieren konnte nicht gestartet werden. Versuche es erneut.';

  @override
  String get compressRunTitle => 'Wird komprimiert';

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
  String get compressPreparing => 'Wird vorbereitet';

  @override
  String get compressProgressLabel => 'Komprimierungsfortschritt';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count komprimierte Kopien erstellt',
      one: '$count komprimierte Kopie erstellt',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'In Pictures/KeepSift gespeichert.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done Fotos komprimiert, ',
      one: '$done Foto komprimiert, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped übersprungen',
      one: '$skipped übersprungen',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fotos konnten nicht gelesen werden.',
      one: '$count Foto konnte nicht gelesen werden.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Fotos sind schon klein genug; Komprimieren spart nichts mehr.',
      one: '$count Foto ist schon klein genug; Komprimieren spart nichts mehr.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nach $count Fotos gestoppt',
      one: 'Nach $count Foto gestoppt',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kein Speicher mehr nach $count Fotos',
      one: 'Kein Speicher mehr nach $count Foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Die $count erstellten Kopien bleiben erhalten.',
      one: 'Die erstellte Kopie bleibt erhalten.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Verschiebe die Originale in den Papierkorb und lösche sie endgültig, um Platz zu schaffen.';

  @override
  String get compressResultNoAccess => 'Der Fotozugriff wurde entzogen.';

  @override
  String get compressResultFailed =>
      'Beim Komprimieren ist ein Fehler aufgetreten.';

  @override
  String get compressResultOriginals => 'Originale, unverändert';

  @override
  String get compressResultCopies => 'Neue Kopien';

  @override
  String compressResultExtra(String size) {
    return 'Dein Gerät belegt jetzt $size mehr. Speicher wird erst frei, wenn die Originale endgültig gelöscht sind.';
  }

  @override
  String get compressTrashOriginalsButton => 'Originale in den Papierkorb';

  @override
  String get compressKeepOriginalsButton => 'Originale behalten';

  @override
  String get compressCopiesGone =>
      'Komprimierte Kopien fehlen oder wurden geändert, daher bleiben die Originale.';

  @override
  String get compressNoSpaceTitle => 'Nicht genug Speicher für die Kopien';

  @override
  String get compressNoSpaceBody =>
      'Deine Originale sind unverändert. Schaffe etwas Platz und versuche es erneut.';

  @override
  String get compressFailedTitle => 'Fotos konnten nicht komprimiert werden';

  @override
  String get compressFailedBody =>
      'Deine Originale sind unverändert. Es wurde keine Kopie erstellt.';

  @override
  String get compressNoAccessBody =>
      'Der Fotozugriff wurde entzogen. Deine Originale sind unverändert.';

  @override
  String get compressAllSmallTitle => 'Fotos sind schon klein genug';

  @override
  String get compressAllSmallBody =>
      'Komprimieren spart keinen Platz, daher wurde keine Kopie erstellt. Deine Originale sind unverändert.';

  @override
  String get homeToolsTitle => 'Werkzeuge';

  @override
  String get proFeatureCompress => 'Fotos komprimieren und Platz sparen';
}
