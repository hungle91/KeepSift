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
      other: '$count vergelijkbare foto\'s.',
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
    return 'De bewaarde foto is het scherpst, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'De bewaarde foto is het grootst, $size.';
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
      other: '$count foto\'s genomen binnen ',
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
      other: '$count foto\'s genomen binnen ',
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
      other: '$count foto\'s genomen binnen ',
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
  String get scanStageFullHash => 'Identieke foto\'s bevestigen';

  @override
  String get scanStageBurst => 'Serieopnamen zoeken';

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
  String get scanNotificationTitle => 'Foto\'s scannen';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Scanvoortgang';

  @override
  String get scanErrorTitle => 'Scan gestopt';

  @override
  String get scanNoAccessBody =>
      'De toegang tot foto\'s is ingetrokken. Er is niets verwijderd.';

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
  String get onboardingPermissionTitle =>
      'Toegang tot foto\'s en video\'s nodig';

  @override
  String get onboardingPermissionBody =>
      'Om ruimte te meten en dubbele bestanden te vinden.';

  @override
  String get onboardingPrivacyTitle => 'Foto\'s verlaten je telefoon nooit';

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
      'Aantal keer gebruik en fouten, geen bestandsnamen of foto\'s.';

  @override
  String get onboardingPolicyLink => 'Privacybeleid';

  @override
  String get onboardingLater => 'Later';

  @override
  String get onboardingAllow => 'Toegang tot foto\'s en video\'s toestaan';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groepen dubbele foto\'s · $size',
      one: '$count groep dubbele foto\'s · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Resultaat van de laatste scan';

  @override
  String get neverScannedTitle => 'Nog niet gescand';

  @override
  String get neverScannedBody =>
      'Scan om dubbele foto\'s en serieopnamen te vinden. Foto\'s verlaten je apparaat nooit.';

  @override
  String get noDuplicatesTitle => 'Geen duplicaten gevonden';

  @override
  String get noDuplicatesBody =>
      'De laatste scan vond geen dubbele foto\'s of serieopnamen.';

  @override
  String get limitedAccessBanner =>
      'Je hebt maar enkele foto\'s toegestaan. Cijfers en scanresultaten zijn onvolledig.';

  @override
  String get limitedAccessAllowAll => 'Alles toestaan';

  @override
  String get homeNoAccessTitle => 'Geen toegang tot foto\'s';

  @override
  String get homeNoAccessBody =>
      'Sta toegang toe om dubbele foto\'s te vinden. Foto\'s verlaten je telefoon nooit.';

  @override
  String get homeNoAccessButton => 'Toegang toestaan';

  @override
  String get audioNotGrantedNote =>
      'Audiotoegang is niet toegestaan, dus dit deel telt mee bij “Apps, systeem en overig”.';

  @override
  String get viewProgressButton => 'Voortgang bekijken';
}
