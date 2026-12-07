// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Skanuj';

  @override
  String get navHome => 'Główna';

  @override
  String get navTrash => 'Kosz';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get reasonGroupExact => 'Identyczne co do bajta.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podobnego zdjęcia.',
      many: '$count podobnych zdjęć.',
      few: '$count podobne zdjęcia.',
      one: '$count podobne zdjęcie.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Zachowane zdjęcie jest ulubione.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Zachowane zdjęcie to oryginał w $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Zachowane zdjęcie ma najwyższą rozdzielczość.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Zachowane zdjęcie jest najostrzejsze, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Zachowane zdjęcie jest największe, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Zachowane zdjęcie to najstarsza kopia.';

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
      other: '$count zdjęcia zrobione w ciągu ',
      many: '$count zdjęć zrobionych w ciągu ',
      few: '$count zdjęcia zrobione w ciągu ',
      one: '$count zdjęcie zrobione w ciągu ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekund',
      one: '$seconds sekundy',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdjęcia zrobione w ciągu ',
      many: '$count zdjęć zrobionych w ciągu ',
      few: '$count zdjęcia zrobione w ciągu ',
      one: '$count zdjęcie zrobione w ciągu ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minut',
      one: '$minutes minuty',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zdjęcia zrobione w ciągu ',
      many: '$count zdjęć zrobionych w ciągu ',
      few: '$count zdjęcia zrobione w ciągu ',
      one: '$count zdjęcie zrobione w ciągu ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godzin',
      one: '$hours godziny',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return 'Wolne: $size';
  }

  @override
  String storageUsed(String used, String total) {
    return 'Zajęte $used z $total';
  }

  @override
  String get categoryImages => 'Zdjęcia';

  @override
  String get categoryVideos => 'Filmy';

  @override
  String get categoryAudio => 'Dźwięk';

  @override
  String get categoryOther => 'Aplikacje, system i inne';

  @override
  String get categoryNoPermission => 'Brak uprawnień';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Zdjęcia $images, filmy $videos, dźwięk $audio, inne $other, wolne $free';
  }

  @override
  String get rulerAudioNotMeasured => 'niezmierzone';

  @override
  String get storageErrorBanner =>
      'Nie można odczytać pamięci. Pokazano ostatnie wartości.';

  @override
  String get storageErrorTitle => 'Nie można odczytać pamięci';

  @override
  String get storageErrorBody =>
      'Podczas odczytu pamięci telefonu wystąpił błąd. Spróbuj ponownie.';

  @override
  String get retryButton => 'Spróbuj ponownie';

  @override
  String get loadingLabel => 'Ładowanie';

  @override
  String get scanTitle => 'Skanowanie';

  @override
  String get scanPreparing => 'Przygotowywanie';

  @override
  String get scanStageIndexing => 'Indeksowanie biblioteki';

  @override
  String get scanStageQuickHash => 'Porównywanie zawartości';

  @override
  String get scanStageFullHash => 'Potwierdzanie identycznych zdjęć';

  @override
  String get scanStageBurst => 'Szukanie zdjęć seryjnych';

  @override
  String get scanBackgroundNotify =>
      'Możesz opuścić ten ekran. Skanowanie trwa dalej i widać je w powiadomieniu.';

  @override
  String get scanBackground =>
      'Możesz opuścić ten ekran. Skanowanie trwa dalej.';

  @override
  String get scanNotifyButton => 'Pokaż postęp w powiadomieniu';

  @override
  String get scanCancelButton => 'Anuluj';

  @override
  String get scanNotificationTitle => 'Skanowanie zdjęć';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Postęp skanowania';

  @override
  String get scanErrorTitle => 'Skanowanie zatrzymane';

  @override
  String get scanNoAccessBody =>
      'Dostęp do zdjęć został cofnięty. Nic nie zostało usunięte.';

  @override
  String get scanFailedBody =>
      'Podczas skanowania wystąpił błąd. Nic nie zostało usunięte.';

  @override
  String get scanGrantAccessButton => 'Zezwól na dostęp ponownie';

  @override
  String get scanProgressLabel => 'Postęp skanowania';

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
  String get onboardingTitle => 'Zobacz, dlaczego telefon jest pełny';

  @override
  String get onboardingPermissionTitle => 'Potrzebny dostęp do zdjęć i filmów';

  @override
  String get onboardingPermissionBody =>
      'Aby zmierzyć miejsce i znaleźć duplikaty.';

  @override
  String get onboardingPrivacyTitle => 'Zdjęcia nigdy nie opuszczają telefonu';

  @override
  String get onboardingPrivacyBody => 'Cała analiza działa na telefonie.';

  @override
  String get onboardingControlTitle => 'Ty decydujesz, co usunąć';

  @override
  String get onboardingControlBody =>
      'Nic nie zniknie bez Twojego potwierdzenia.';

  @override
  String get onboardingAnalyticsTitle => 'Wysyłaj dane anonimowe';

  @override
  String get onboardingAnalyticsBody =>
      'Liczba użyć i błędy, bez nazw plików i zdjęć.';

  @override
  String get onboardingPolicyLink => 'Polityka prywatności';

  @override
  String get onboardingLater => 'Później';

  @override
  String get onboardingAllow => 'Zezwól na dostęp do zdjęć i filmów';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grupy zduplikowanych zdjęć · $size',
      many: '$count grup zduplikowanych zdjęć · $size',
      few: '$count grupy zduplikowanych zdjęć · $size',
      one: '$count grupa zduplikowanych zdjęć · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Wynik ostatniego skanowania';

  @override
  String get neverScannedTitle => 'Jeszcze nie skanowano';

  @override
  String get neverScannedBody =>
      'Zeskanuj, aby znaleźć duplikaty i zdjęcia seryjne. Zdjęcia nigdy nie opuszczają urządzenia.';

  @override
  String get noDuplicatesTitle => 'Nie znaleziono duplikatów';

  @override
  String get noDuplicatesBody =>
      'Ostatnie skanowanie nie znalazło duplikatów ani zdjęć seryjnych.';

  @override
  String get limitedAccessBanner =>
      'Zezwolono tylko na część zdjęć. Liczby i wyniki skanowania są niepełne.';

  @override
  String get limitedAccessAllowAll => 'Zezwól na wszystkie';

  @override
  String get homeNoAccessTitle => 'Brak dostępu do zdjęć';

  @override
  String get homeNoAccessBody =>
      'Zezwól na dostęp, aby znajdować duplikaty. Zdjęcia nigdy nie opuszczają telefonu.';

  @override
  String get homeNoAccessButton => 'Zezwól na dostęp';

  @override
  String get audioNotGrantedNote =>
      'Brak uprawnień do dźwięku, więc ta część jest wliczona do „Aplikacje, system i inne”.';

  @override
  String get viewProgressButton => 'Zobacz postęp';
}
