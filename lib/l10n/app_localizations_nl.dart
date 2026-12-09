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
  String get navHome => 'Home';

  @override
  String get navTrash => 'Prullenbak';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get reasonGroupExact => 'Byte voor byte identiek.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vergelijkbare foto’s.',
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
    return 'De bewaarde foto is de scherpste, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'De bewaarde foto is de grootste, $size.';
  }

  @override
  String get reasonKeepEarliest => 'De bewaarde foto is de oudste kopie.';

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
      other: '$count foto’s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconden',
      one: '$seconds seconde',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuten',
      one: '$minutes minuut',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s genomen binnen ',
      one: '$count foto genomen binnen ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours uur',
      one: '$hours uur',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size vrij';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used gebruikt van $total';
  }

  @override
  String get categoryImages => 'Foto’s';

  @override
  String get categoryVideos => 'Video’s';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Apps, systeem en overig';

  @override
  String get categoryNoPermission => 'Niet toegestaan';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Foto’s $images, video’s $videos, audio $audio, overig $other, vrij $free';
  }

  @override
  String get rulerAudioNotMeasured => 'niet gemeten';

  @override
  String get storageErrorBanner =>
      'Opslag kan niet worden gelezen. De laatste cijfers worden getoond.';

  @override
  String get storageErrorTitle => 'Opslag niet leesbaar';

  @override
  String get storageErrorBody =>
      'Er ging iets mis bij het lezen van de telefoonopslag. Probeer het opnieuw.';

  @override
  String get retryButton => 'Opnieuw proberen';

  @override
  String get loadingLabel => 'Laden';

  @override
  String get scanTitle => 'Bezig met scannen';

  @override
  String get scanPreparing => 'Voorbereiden';

  @override
  String get scanStageIndexing => 'Bibliotheek indexeren';

  @override
  String get scanStageQuickHash => 'Inhoud vergelijken';

  @override
  String get scanStageFullHash => 'Identieke foto’s bevestigen';

  @override
  String get scanStageBurst => 'Serieopnamen zoeken';

  @override
  String get scanStageAnalyze => 'Elke foto analyseren';

  @override
  String get scanStageCompare => 'Hele bibliotheek vergelijken';

  @override
  String get scanBackgroundNotify =>
      'Je kunt dit scherm verlaten. De scan loopt door en verschijnt in een melding.';

  @override
  String get scanBackground =>
      'Je kunt dit scherm verlaten. De scan loopt door.';

  @override
  String get scanNotifyButton => 'Voortgang tonen in een melding';

  @override
  String get scanCancelButton => 'Annuleren';

  @override
  String get scanNotificationTitle => 'Foto’s scannen';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Scanvoortgang';

  @override
  String get compressNotificationTitle => 'Foto’s comprimeren';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Compressievoortgang';

  @override
  String get compressCancelButton => 'Annuleren';

  @override
  String get scanErrorTitle => 'Scan gestopt';

  @override
  String get scanNoAccessBody =>
      'De toegang tot foto’s is ingetrokken. Er is niets verwijderd.';

  @override
  String get scanFailedBody =>
      'Er ging iets mis tijdens het scannen. Er is niets verwijderd.';

  @override
  String get scanGrantAccessButton => 'Toegang opnieuw toestaan';

  @override
  String get scanProgressLabel => 'Scanvoortgang';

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
  String get onboardingTitle => 'Zie waarom je telefoon vol is';

  @override
  String get onboardingPermissionTitle => 'Toegang tot foto’s en video’s nodig';

  @override
  String get onboardingPermissionBody =>
      'Om ruimte te meten en dubbele bestanden te vinden.';

  @override
  String get onboardingPrivacyTitle => 'Foto’s verlaten je telefoon nooit';

  @override
  String get onboardingPrivacyBody => 'Alle analyse gebeurt op de telefoon.';

  @override
  String get onboardingControlTitle => 'Jij bepaalt wat er wordt verwijderd';

  @override
  String get onboardingControlBody =>
      'Er wordt niets verwijderd zonder jouw bevestiging.';

  @override
  String get onboardingAnalyticsTitle => 'Anonieme gegevens verzenden';

  @override
  String get onboardingAnalyticsBody =>
      'Gebruikscijfers en fouten, geen bestandsnamen of foto’s.';

  @override
  String get onboardingPolicyLink => 'Privacybeleid';

  @override
  String get onboardingLater => 'Later';

  @override
  String get onboardingAllow => 'Toegang tot foto’s en video’s toestaan';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groepen dubbele foto’s · $size',
      one: '$count groep dubbele foto’s · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Resultaat van de laatste scan';

  @override
  String suggestionTrashTitle(String size) {
    return 'Prullenbak bevat $size';
  }

  @override
  String get suggestionTrashBody =>
      'Neemt nog ruimte in tot je het definitief verwijdert';

  @override
  String get neverScannedTitle => 'Nog niet gescand';

  @override
  String get neverScannedBody =>
      'Scan om dubbele foto’s en serieopnamen te vinden. Foto’s verlaten je apparaat nooit.';

  @override
  String get noDuplicatesTitle => 'Geen duplicaten gevonden';

  @override
  String get noDuplicatesBody =>
      'De laatste scan vond geen dubbele foto’s of serieopnamen.';

  @override
  String get limitedAccessBanner =>
      'Je hebt maar enkele foto’s toegestaan. Cijfers en scanresultaten zijn onvolledig.';

  @override
  String get limitedAccessAllowAll => 'Alles toestaan';

  @override
  String get resultsTitle => 'Scanresultaat';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'kan worden vrijgemaakt uit $count groepen',
      one: 'kan worden vrijgemaakt uit $count groep',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count onleesbare items overgeslagen',
      one: '$count onleesbaar item overgeslagen',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s bekeken',
      one: '$count foto bekeken',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Groepen filteren';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterExact => '100% identiek';

  @override
  String get filterBurst => 'Serieopnamen';

  @override
  String get filterSimilar => 'Vergelijkbaar';

  @override
  String groupTitleExact(String size) {
    return '100% identiek · maakt $size vrij';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Serieopname · maakt $size vrij';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Vergelijkbaar · maakt $size vrij';
  }

  @override
  String get groupSelectLabel => 'Alle foto’s selecteren behalve de bewaarde';

  @override
  String get thumbKeep => 'Bewaren';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position, bewaard, niet geselecteerd',
      'selected': 'Foto $position, geselecteerd',
      'other': 'Foto $position, niet geselecteerd',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count andere foto’s tonen',
      one: '$count andere foto tonen',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Geen dubbele foto’s gevonden';

  @override
  String get resultsHomeButton => 'Terug naar Home';

  @override
  String get adLabel => 'Advertentie';

  @override
  String get resultsErrorBody =>
      'Het scanresultaat kon niet worden gelezen. Er is niets verwijderd.';

  @override
  String get resultsRescanButton => 'Opnieuw scannen';

  @override
  String get resultsFilterEmptyExact => 'Geen identieke groepen meer';

  @override
  String get resultsFilterEmptyBurst => 'Geen groepen serieopnamen meer';

  @override
  String get resultsFilterEmptyBody => 'De andere groepen zijn er nog.';

  @override
  String get resultsShowAll => 'Alles tonen';

  @override
  String get resultsSimilarButton =>
      'Vergelijkbare foto’s in de bibliotheek zoeken';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items geselecteerd',
      one: '$count item geselecteerd',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Vergelijkbare foto’s in de bibliotheek zoeken · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'In de prullenbak neemt $size nog ruimte in tot je het definitief verwijdert.';
  }

  @override
  String get similarTitle => 'Vergelijkbare foto’s';

  @override
  String get whatIfTrashButton =>
      'Naar prullenbak · ongedaan maken binnen 30 dagen';

  @override
  String similarSummary(String groups) {
    return '$groups. Nog niets geselecteerd.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Definitief verwijderen · maakt nu $size vrij';
  }

  @override
  String get similarEmptyTitle => 'Geen vergelijkbare foto’s gevonden';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items opruimen',
      one: '$count item opruimen',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Terug naar resultaten';

  @override
  String get whatIfBarLabel => 'Geselecteerde items';

  @override
  String get whatIfClose => 'Sluiten';

  @override
  String get homeNoAccessTitle => 'Geen toegang tot foto’s';

  @override
  String get homeNoAccessBody =>
      'Sta toegang toe om dubbele foto’s te vinden. Foto’s verlaten je telefoon nooit.';

  @override
  String get homeNoAccessButton => 'Toegang toestaan';

  @override
  String get audioNotGrantedNote =>
      'Audiotoegang is niet toegestaan, dus dit deel telt mee bij “Apps, systeem en overig”.';

  @override
  String get viewProgressButton => 'Voortgang bekijken';

  @override
  String otherSheetTitle(String size) {
    return 'Apps, systeem en overig · $size';
  }

  @override
  String get otherSheetIntro =>
      'Dit is het deel van de gebruikte ruimte dat overblijft na aftrek van foto’s, video’s en audio. Het bevat:';

  @override
  String get otherSheetApps => 'Apps en hun gegevens';

  @override
  String get otherSheetSystem => 'Het besturingssysteem';

  @override
  String get otherSheetFiles => 'Documenten en andere bestanden';

  @override
  String get otherSheetNoListing =>
      'KeepSift vraagt geen toestemming om dit deel weer te geven.';

  @override
  String get otherSheetLimitedWarning =>
      'Dit deel bevat nog foto’s en audio die de app niet mag zien.';

  @override
  String get otherSheetPhotosWarning =>
      'Dit deel bevat nog foto’s en video’s die de app niet mag zien.';

  @override
  String get otherSheetAudioWarning =>
      'Dit deel bevat nog audio die de app niet mag zien.';

  @override
  String get otherSheetGotIt => 'Begrepen';

  @override
  String compareTitle(int position, int total) {
    return 'Vergelijken · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Foto';

  @override
  String get comparePrevious => 'Vorige foto';

  @override
  String get compareNext => 'Volgende foto';

  @override
  String get compareErrorTitle => 'Foto kan niet worden geopend';

  @override
  String get compareErrorBody =>
      'Het bestand is mogelijk verwijderd of beschadigd.';

  @override
  String get compareBack => 'Terug';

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
      other: '$count foto’s',
      one: '$count foto',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Fotogroep';

  @override
  String get groupKeepThis => 'Deze foto bewaren';

  @override
  String groupSelectPhoto(int position) {
    return 'Foto $position selecteren';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Foto $position bekijken, bewaard',
      'other': 'Foto $position bekijken',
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
  String get groupEmptyTitle => 'Deze groep bestaat niet meer';

  @override
  String get groupEmptyBody => 'De foto’s zijn elders verwijderd of gewijzigd.';

  @override
  String get groupEmptyButton => 'Terug naar resultaten';

  @override
  String get groupErrorTitle => 'Deze groep is niet te lezen';

  @override
  String get groupErrorBody => 'Er is niets verwijderd.';

  @override
  String get compareKeepLower => 'In plaats daarvan de onderste bewaren';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items naar de prullenbak verplaatst',
      one: '$count item naar de prullenbak verplaatst',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Er komt pas ruimte vrij als je de prullenbak leegt, of uiterlijk na 30 dagen.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done items verplaatst, ',
      one: '$done item verplaatst, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'nog $left over',
      one: 'nog $left over',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items konden niet worden verplaatst en staan nog op dezelfde plek.',
      one:
          '$count item kon niet worden verplaatst en staat nog op dezelfde plek.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Nu vrijgemaakt';

  @override
  String get cleanupHeldInTrash => 'Bezet in prullenbak';

  @override
  String get cleanupEmptyTrashButton => 'Prullenbak legen';

  @override
  String get cleanupUndoButton => 'Ongedaan maken';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items opnieuw proberen',
      one: '$count item opnieuw proberen',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Klaar';

  @override
  String get cleanupTrashing => 'Naar prullenbak verplaatsen';

  @override
  String get cleanupTrashFailed =>
      'Er is niets naar de prullenbak verplaatst. Probeer het opnieuw.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items definitief verwijderd',
      one: '$count item definitief verwijderd',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free vrij van $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done items verwijderd, ',
      one: '$done item verwijderd, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'nog $left over',
      one: 'nog $left over',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items konden niet worden verwijderd en staan nog op dezelfde plek.',
      one:
          '$count item kon niet worden verwijderd en staat nog op dezelfde plek.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Verwijderen';

  @override
  String get cleanupDeleteFailed =>
      'Er ging iets mis bij het verwijderen. Scan opnieuw om de lijst bij te werken.';

  @override
  String get cleanupRestoring => 'Terugzetten';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items teruggezet',
      one: '$count item teruggezet',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done items teruggezet, ',
      one: '$done item teruggezet, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left nog in de prullenbak',
      one: '$left nog in de prullenbak',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Terugzetten is mislukt. De items staan nog in de prullenbak.';

  @override
  String get trashHeldNote =>
      'in de prullenbak, neemt nog ruimte in. Het systeem verwijdert het definitief na hooguit 30 dagen.';

  @override
  String get historyTitle => 'Opschoongeschiedenis';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nog $days dagen',
      one: 'nog $days dag',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Foto';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'De prullenbak is leeg';

  @override
  String get trashEmptyBody =>
      'Items die je hierheen verplaatst, kun je 30 dagen terugzetten.';

  @override
  String get trashErrorTitle => 'Kan de prullenbak niet lezen';

  @override
  String get trashErrorBody => 'Er is niets gewijzigd.';

  @override
  String get trashNoAccessTitle => 'Geen toegang tot foto’s en video’s';

  @override
  String get trashNoAccessBody =>
      'Geef toegang om te zien wat er in de prullenbak staat en hoeveel ruimte het inneemt.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Gesorteerd op grootte, grootste eerst.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name selecteren';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Nog geen foto’s';

  @override
  String get categoryEmptyPhotosBody =>
      'Foto’s op deze telefoon verschijnen hier.';

  @override
  String get categoryEmptyVideosTitle => 'Nog geen video’s';

  @override
  String get categoryEmptyVideosBody =>
      'Video’s op deze telefoon verschijnen hier.';

  @override
  String get categoryErrorTitle => 'De lijst kon niet worden gelezen';

  @override
  String get categoryErrorBody => 'Probeer het zo meteen opnieuw.';

  @override
  String get categoryMoreFailed => 'Meer laden is niet gelukt';

  @override
  String get categoryOpenFailed => 'Geen app kan dit bestand openen.';

  @override
  String get categoryNoAccessBody =>
      'Geef toegang om je foto’s en video’s op grootte te tonen.';

  @override
  String get categoryAudioNoAccessTitle => 'Geen toegang tot audio';

  @override
  String get categoryAudioNoAccessBody =>
      'Alleen voor deze lijst. De rest van de app werkt gewoon.';

  @override
  String get categoryEmptyAudioTitle => 'Nog geen audiobestanden';

  @override
  String get categoryEmptyAudioBody =>
      'Audiobestanden op deze telefoon verschijnen hier.';

  @override
  String get categoryItemAudio => 'Audiobestand';

  @override
  String get trashSelectAll => 'Alles selecteren';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items geselecteerd',
      one: '$count item geselecteerd',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Geselecteerde items';

  @override
  String get trashRestoreButton => 'Terugzetten';

  @override
  String get trashActionsButton => 'Verwijderen of terugzetten';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items definitief verwijderd',
      one: '$count item definitief verwijderd',
    );
    return '$_temp0 · $size vrijgemaakt';
  }

  @override
  String get trashDeleteFailed =>
      'Verwijderen is mislukt. De lijst is opnieuw geladen.';

  @override
  String get historyFreedNote =>
      'vrijgemaakt door definitief te verwijderen. Verplaatsen naar de prullenbak telt niet mee.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size vrijgemaakt';
  }

  @override
  String get historyEmptyTitle => 'Nog niets opgeruimd';

  @override
  String get historyEmptyBody =>
      'Alles wat je verwijdert of terugzet, wordt hier vastgelegd.';

  @override
  String get historyErrorTitle => 'Kan de geschiedenis niet lezen';

  @override
  String get historyErrorBody => 'Je foto’s zijn niet aangetast.';

  @override
  String get settingsPolicyOffline =>
      'Geen netwerk, dus het privacybeleid kan nog niet worden geopend.';

  @override
  String get settingsAdChoices => 'Privacykeuzes voor advertenties';

  @override
  String get settingsAdChoicesOffline =>
      'Geen netwerk: privacykeuzes voor advertenties kunnen nog niet worden geopend.';

  @override
  String get languageTitle => 'Taal';

  @override
  String get languageSystem => 'Systeemstandaard';

  @override
  String get translationReportTitle => 'Vertaalfout melden';

  @override
  String get translationReportSubject => 'Vertaalfout in KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Scherm:\n\nFoute tekst:\n\nBetere tekst:\n\n---\nApp-taal: $language\nApp-versie: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Eenmalige aankoop, geen abonnement.';

  @override
  String get proColFeature => 'Functie';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Inbegrepen';

  @override
  String get proFeatureAnalysis => 'Opslaganalyse, What-if, redenen';

  @override
  String get proFeatureDuplicates => 'Dubbele foto’s en serieopnamen';

  @override
  String get proFeatureSimilar => 'Vergelijkbare foto’s in de bibliotheek';

  @override
  String get proFeatureAds => 'Advertenties';

  @override
  String get proNotIncluded => 'Niet inbegrepen';

  @override
  String get proAdsFree => 'Ja';

  @override
  String get proAdsPro => 'Nee';

  @override
  String proBuyButton(String price) {
    return 'Eenmalig kopen · $price';
  }

  @override
  String get proPriceLoading => 'Prijs ophalen…';

  @override
  String get proPriceError =>
      'Kan de prijs niet ophalen. Controleer je netwerkverbinding.';

  @override
  String get proPending =>
      'Aankoop in behandeling. Pro wordt actief zodra Google Play bevestigt.';

  @override
  String get proNotFound => 'Geen aankoop gevonden op dit account.';

  @override
  String get proRestoreFailed =>
      'Google Play is niet bereikbaar. Probeer het opnieuw.';

  @override
  String get proBuyFailed => 'De aankoop is mislukt. Probeer het opnieuw.';

  @override
  String get proSuccessTitle => 'KeepSift Pro is actief';

  @override
  String get proSuccessBody => 'Advertenties staan uit.';

  @override
  String get proContinue => 'Doorgaan';

  @override
  String get proRestoreButton => 'Aankoop herstellen';

  @override
  String get proClose => 'Sluiten';

  @override
  String get settingsProSubtitle => 'Geen advertenties, eenmalige aankoop';

  @override
  String get settingsProOwned => 'Ontgrendeld. Geen advertenties.';

  @override
  String get settingsProPending => 'Wachten op bevestiging van Google Play';

  @override
  String get proRestoredSnack => 'Pro hersteld';

  @override
  String get settingsSensitivityTitle =>
      'Gevoeligheid voor vergelijkbare foto’s';

  @override
  String get settingsSensitivityBody =>
      'Strenger betekent minder vergissingen.';

  @override
  String get settingsSensitivityLabel => 'Gevoeligheid';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Foto’s comprimeren';

  @override
  String get compressLevelLabel => 'Compressieniveau';

  @override
  String get compressLevelSafe => 'Veilig';

  @override
  String get compressLevelBalanced => 'Gebalanceerd';

  @override
  String get compressLevelMax => 'Maximaal';

  @override
  String get compressDescSafe =>
      'Behoudt de volledige resolutie, de datum en de details van elke foto.';

  @override
  String get compressDescBalanced =>
      'Verkleint matig en behoudt de datum en de details van elke foto.';

  @override
  String get compressDescMax =>
      'Maakt de kleinste bestanden en behoudt de datum en de details van elke foto. Fijne details kunnen zachter worden.';

  @override
  String get compressFilterLabel => 'Compressiestatus';

  @override
  String get compressFilterNot => 'Niet gecomprimeerd';

  @override
  String get compressFilterDone => 'Gecomprimeerd';

  @override
  String get compressDoneNote =>
      'Bevat gecomprimeerde originelen en hun kopieën. Ze kunnen niet opnieuw worden gecomprimeerd.';

  @override
  String get compressBadge => 'Gecomprimeerd';

  @override
  String compressPhotoDone(int position) {
    return 'Foto $position, gecomprimeerd';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → ongeveer $after';
  }

  @override
  String get compressKept => 'Je originele foto’s blijven ongewijzigd.';

  @override
  String get compressPick => 'Kies foto’s om de schatting te zien.';

  @override
  String get compressEstimating =>
      'Een paar foto’s worden gecomprimeerd om te schatten…';

  @override
  String get compressEstimateFailed => 'De besparing kon niet worden geschat.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s comprimeren',
      one: '$count foto comprimeren',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Er loopt een scan. Je kunt comprimeren als die klaar is.';

  @override
  String get compressNoLocation =>
      'Gecomprimeerde kopieën bewaren niet waar de foto is genomen, omdat het lezen van de locatie in foto’s niet is toegestaan.';

  @override
  String get compressAllow => 'Toestaan';

  @override
  String get compressEmptyTitle => 'Geen foto’s om te comprimeren';

  @override
  String get compressEmptyBody =>
      'Je foto’s zijn al klein of toegang is niet toegestaan.';

  @override
  String get compressAllDoneTitle => 'Geen foto’s meer om te comprimeren';

  @override
  String get compressAllDoneBody =>
      'Gecomprimeerde foto’s staan onder Gecomprimeerd.';

  @override
  String get compressViewDone => 'Gecomprimeerde foto’s bekijken';

  @override
  String get compressErrorTitle => 'Je foto’s konden niet worden gelezen';

  @override
  String get compressErrorBody => 'Er is geen bestand gemaakt of verwijderd.';

  @override
  String get compressBusy =>
      'Er loopt een scan. Probeer het opnieuw als die klaar is.';

  @override
  String get compressStartFailed =>
      'Comprimeren kon niet starten. Probeer het opnieuw.';

  @override
  String get compressRunTitle => 'Bezig met comprimeren';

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
  String get compressPreparing => 'Voorbereiden';

  @override
  String get compressProgressLabel => 'Compressievoortgang';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gecomprimeerde kopieën gemaakt',
      one: '$count gecomprimeerde kopie gemaakt',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Opgeslagen in Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done foto’s gecomprimeerd, ',
      one: '$done foto gecomprimeerd, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped overgeslagen',
      one: '$skipped overgeslagen',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto’s konden niet worden gelezen.',
      one: '$count foto kon niet worden gelezen.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count foto’s zijn al klein genoeg; comprimeren bespaart niets meer.',
      one: '$count foto is al klein genoeg; comprimeren bespaart niets meer.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gestopt na $count foto’s',
      one: 'Gestopt na $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geen ruimte meer na $count foto’s',
      one: 'Geen ruimte meer na $count foto',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'De $count gemaakte kopieën blijven bewaard.',
      one: 'De gemaakte kopie blijft bewaard.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Zet de originelen in de prullenbak en verwijder ze daarna definitief om ruimte te maken.';

  @override
  String get compressResultNoAccess => 'De toegang tot foto’s is ingetrokken.';

  @override
  String get compressResultFailed => 'Er ging iets mis bij het comprimeren.';

  @override
  String get compressResultOriginals => 'Originelen, ongewijzigd';

  @override
  String get compressResultCopies => 'Nieuwe kopieën';

  @override
  String compressResultExtra(String size) {
    return 'Je telefoon gebruikt nu $size meer. De ruimte neemt pas af als de originelen definitief zijn verwijderd.';
  }

  @override
  String get compressTrashOriginalsButton => 'Originelen naar prullenbak';

  @override
  String get compressKeepOriginalsButton => 'Originelen bewaren';

  @override
  String get compressCopiesGone =>
      'De gecomprimeerde kopieën zijn weg of gewijzigd, dus de originelen blijven.';

  @override
  String get compressNoSpaceTitle => 'Niet genoeg ruimte voor de kopieën';

  @override
  String get compressNoSpaceBody =>
      'Je originelen blijven ongewijzigd. Maak wat ruimte vrij en probeer het opnieuw.';

  @override
  String get compressFailedTitle => 'Foto’s konden niet worden gecomprimeerd';

  @override
  String get compressFailedBody =>
      'Je originelen blijven ongewijzigd. Er is geen kopie gemaakt.';

  @override
  String get compressNoAccessBody =>
      'Toegang tot foto’s ingetrokken. Je originelen blijven ongewijzigd.';

  @override
  String get compressAllSmallTitle => 'Foto’s zijn al klein genoeg';

  @override
  String get compressAllSmallBody =>
      'Comprimeren bespaart geen ruimte, dus is er geen kopie gemaakt. Je originelen blijven ongewijzigd.';

  @override
  String get homeToolsTitle => 'Hulpmiddelen';

  @override
  String get proFeatureCompress => 'Foto’s comprimeren om ruimte te besparen';
}
