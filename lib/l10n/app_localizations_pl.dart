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
  String get reasonKeepFavorite =>
      'Zachowane zdjęcie jest oznaczone jako ulubione.';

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
  String get scanStageAnalyze => 'Analiza każdego zdjęcia';

  @override
  String get scanStageCompare => 'Porównywanie całej biblioteki';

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
  String get compressNotificationTitle => 'Kompresowanie zdjęć';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Postęp kompresji';

  @override
  String get compressCancelButton => 'Anuluj';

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
      'Nic nie zostanie usunięte bez potwierdzenia.';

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
  String suggestionTrashTitle(String size) {
    return 'Kosz zajmuje $size';
  }

  @override
  String get suggestionTrashBody =>
      'Nadal zajmuje miejsce, dopóki nie opróżnisz kosza';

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
  String get resultsTitle => 'Wyniki skanowania';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'można zwolnić z $count grupy',
      many: 'można zwolnić z $count grup',
      few: 'można zwolnić z $count grup',
      one: 'można zwolnić z $count grupy',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pominięto $count nieczytelnego elementu',
      many: 'pominięto $count nieczytelnych elementów',
      few: 'pominięto $count nieczytelne elementy',
      one: 'pominięto $count nieczytelny element',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sprawdzono $count zdjęcia',
      many: 'Sprawdzono $count zdjęć',
      few: 'Sprawdzono $count zdjęcia',
      one: 'Sprawdzono $count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filtruj grupy';

  @override
  String get filterAll => 'Wszystkie';

  @override
  String get filterExact => '100% identyczne';

  @override
  String get filterBurst => 'Zdjęcia seryjne';

  @override
  String get filterSimilar => 'Podobne';

  @override
  String groupTitleExact(String size) {
    return '100% identyczne · zwalnia $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Zdjęcia seryjne · zwalnia $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Podobne · zwalnia $size';
  }

  @override
  String get groupSelectLabel =>
      'Zaznacz wszystkie zdjęcia oprócz zachowywanego';

  @override
  String get thumbKeep => 'Zachowaj';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Zdjęcie $position, zachowywane, niezaznaczone',
      'selected': 'Zdjęcie $position, zaznaczone',
      'other': 'Zdjęcie $position, niezaznaczone',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż jeszcze $count zdjęcia',
      many: 'Pokaż jeszcze $count zdjęć',
      few: 'Pokaż jeszcze $count zdjęcia',
      one: 'Pokaż jeszcze $count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Nie znaleziono zduplikowanych zdjęć';

  @override
  String get resultsHomeButton => 'Wróć do ekranu głównego';

  @override
  String get adLabel => 'Reklama';

  @override
  String get resultsErrorBody =>
      'Nie można odczytać wyniku skanowania. Nic nie zostało usunięte.';

  @override
  String get resultsRescanButton => 'Skanuj ponownie';

  @override
  String get resultsFilterEmptyExact => 'Nie ma już grup identycznych';

  @override
  String get resultsFilterEmptyBurst => 'Nie ma już grup zdjęć seryjnych';

  @override
  String get resultsFilterEmptyBody => 'Pozostałe grupy nadal są.';

  @override
  String get resultsShowAll => 'Pokaż wszystkie';

  @override
  String get resultsSimilarButton => 'Znajdź podobne zdjęcia w bibliotece';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono $count elementu',
      many: 'Zaznaczono $count elementów',
      few: 'Zaznaczono $count elementy',
      one: 'Zaznaczono $count element',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Znajdź podobne zdjęcia w bibliotece · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Elementy w koszu nadal zajmują $size, dopóki nie usuniesz ich trwale.';
  }

  @override
  String get similarTitle => 'Podobne zdjęcia';

  @override
  String get whatIfTrashButton => 'Przenieś do kosza · cofnij w ciągu 30 dni';

  @override
  String similarSummary(String groups) {
    return '$groups. Nic jeszcze nie zaznaczono.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Usuń trwale · zwolnij $size od razu';
  }

  @override
  String get similarEmptyTitle => 'Nie znaleziono podobnych zdjęć';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyczyść $count elementu',
      many: 'Wyczyść $count elementów',
      few: 'Wyczyść $count elementy',
      one: 'Wyczyść $count element',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Wróć do wyników';

  @override
  String get whatIfBarLabel => 'Zaznaczone elementy';

  @override
  String get whatIfClose => 'Zamknij';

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

  @override
  String otherSheetTitle(String size) {
    return 'Aplikacje, system i inne · $size';
  }

  @override
  String get otherSheetIntro =>
      'To, co zostaje z zajętej przestrzeni po odjęciu zdjęć, filmów i dźwięku. Obejmuje:';

  @override
  String get otherSheetApps => 'Aplikacje i ich dane';

  @override
  String get otherSheetSystem => 'System operacyjny';

  @override
  String get otherSheetFiles => 'Dokumenty i inne pliki';

  @override
  String get otherSheetNoListing =>
      'KeepSift nie prosi o zgodę na wyświetlenie tej części.';

  @override
  String get otherSheetLimitedWarning =>
      'Ta część nadal zawiera zdjęcia i dźwięki, których aplikacja nie może zobaczyć.';

  @override
  String get otherSheetPhotosWarning =>
      'Ta część nadal zawiera zdjęcia i filmy, których aplikacja nie może zobaczyć.';

  @override
  String get otherSheetAudioWarning =>
      'Ta część nadal zawiera dźwięki, których aplikacja nie może zobaczyć.';

  @override
  String get otherSheetGotIt => 'Rozumiem';

  @override
  String compareTitle(int position, int total) {
    return 'Porównanie · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Zdjęcie';

  @override
  String get comparePrevious => 'Poprzednie zdjęcie';

  @override
  String get compareNext => 'Następne zdjęcie';

  @override
  String get compareErrorTitle => 'Nie można otworzyć zdjęcia';

  @override
  String get compareErrorBody => 'Plik mógł zostać usunięty lub uszkodzony.';

  @override
  String get compareBack => 'Wstecz';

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
      other: '$count zdjęcia',
      many: '$count zdjęć',
      few: '$count zdjęcia',
      one: '$count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Grupa zdjęć';

  @override
  String get groupKeepThis => 'Zachowaj to zdjęcie';

  @override
  String groupSelectPhoto(int position) {
    return 'Zaznacz zdjęcie $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Pokaż zdjęcie $position, zachowane',
      'other': 'Pokaż zdjęcie $position',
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
  String get groupEmptyTitle => 'Tej grupy już nie ma';

  @override
  String get groupEmptyBody =>
      'Zdjęcia zostały usunięte lub zmienione gdzie indziej.';

  @override
  String get groupEmptyButton => 'Wróć do wyników';

  @override
  String get groupErrorTitle => 'Nie można odczytać tej grupy';

  @override
  String get groupErrorBody => 'Nic nie zostało usunięte.';

  @override
  String get compareKeepLower => 'Zamiast tego zachowaj dolne zdjęcie';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count elementu do kosza',
      many: 'Przeniesiono $count elementów do kosza',
      few: 'Przeniesiono $count elementy do kosza',
      one: 'Przeniesiono $count element do kosza',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Miejsce zwolni się dopiero po opróżnieniu kosza albo najpóźniej po 30 dniach.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Przeniesiono $done elementu, ',
      many: 'Przeniesiono $done elementów, ',
      few: 'Przeniesiono $done elementy, ',
      one: 'Przeniesiono $done element, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'zostało $left',
      many: 'zostało $left',
      few: 'zostały $left',
      one: 'został $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu nie udało się przenieść i są nadal na miejscu.',
      many: '$count elementów nie udało się przenieść i są nadal na miejscu.',
      few: '$count elementów nie udało się przenieść i są nadal na miejscu.',
      one: '$count elementu nie udało się przenieść i jest nadal na miejscu.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Zwolnione od razu';

  @override
  String get cleanupHeldInTrash => 'Zajęte w koszu';

  @override
  String get cleanupEmptyTrashButton => 'Opróżnij kosz';

  @override
  String get cleanupUndoButton => 'Cofnij';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ponów dla $count elementu',
      many: 'Ponów dla $count elementów',
      few: 'Ponów dla $count elementów',
      one: 'Ponów dla $count elementu',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Gotowe';

  @override
  String get cleanupTrashing => 'Przenoszenie do kosza';

  @override
  String get cleanupTrashFailed =>
      'Nic nie zostało przeniesione do kosza. Spróbuj ponownie.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trwale usunięto $count elementu',
      many: 'Trwale usunięto $count elementów',
      few: 'Trwale usunięto $count elementy',
      one: 'Trwale usunięto $count element',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return 'Wolne $free z $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Usunięto $done elementu, ',
      many: 'Usunięto $done elementów, ',
      few: 'Usunięto $done elementy, ',
      one: 'Usunięto $done element, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'zostało $left',
      many: 'zostało $left',
      few: 'zostały $left',
      one: 'został $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementu nie udało się usunąć i są nadal na miejscu.',
      many: '$count elementów nie udało się usunąć i są nadal na miejscu.',
      few: '$count elementów nie udało się usunąć i są nadal na miejscu.',
      one: '$count elementu nie udało się usunąć i jest nadal na miejscu.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Usuwanie';

  @override
  String get cleanupDeleteFailed =>
      'Podczas usuwania wystąpił błąd. Przeskanuj ponownie, aby odświeżyć listę.';

  @override
  String get cleanupRestoring => 'Przywracanie';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywrócono $count elementu',
      many: 'Przywrócono $count elementów',
      few: 'Przywrócono $count elementy',
      one: 'Przywrócono $count element',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Przywrócono $done elementu, ',
      many: 'Przywrócono $done elementów, ',
      few: 'Przywrócono $done elementy, ',
      one: 'Przywrócono $done element, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left nadal w koszu',
      many: '$left nadal w koszu',
      few: '$left nadal w koszu',
      one: '$left nadal w koszu',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Nie udało się przywrócić. Elementy nadal są w koszu.';

  @override
  String get trashHeldNote =>
      'w koszu, nadal zajmuje miejsce. System usuwa je trwale najpóźniej po 30 dniach.';

  @override
  String get historyTitle => 'Historia czyszczenia';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'zostało $days dnia',
      many: 'zostało $days dni',
      few: 'zostały $days dni',
      one: 'został $days dzień',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Zdjęcie';

  @override
  String get trashItemVideo => 'Film';

  @override
  String get trashEmptyTitle => 'Kosz jest pusty';

  @override
  String get trashEmptyBody =>
      'Elementy przeniesione tutaj można przywrócić przez 30 dni.';

  @override
  String get trashErrorTitle => 'Nie udało się odczytać kosza';

  @override
  String get trashErrorBody => 'Nic nie zostało zmienione.';

  @override
  String get trashNoAccessTitle => 'Brak dostępu do zdjęć i filmów';

  @override
  String get trashNoAccessBody =>
      'Zezwól na dostęp, aby zobaczyć zawartość kosza i zajmowane miejsce.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote =>
      'Posortowane według rozmiaru, od największych.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Zaznacz: $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Brak zdjęć';

  @override
  String get categoryEmptyPhotosBody =>
      'Zdjęcia z tego telefonu pojawią się tutaj.';

  @override
  String get categoryEmptyVideosTitle => 'Brak filmów';

  @override
  String get categoryEmptyVideosBody =>
      'Filmy z tego telefonu pojawią się tutaj.';

  @override
  String get categoryErrorTitle => 'Nie udało się odczytać listy';

  @override
  String get categoryErrorBody => 'Spróbuj ponownie za chwilę.';

  @override
  String get categoryMoreFailed => 'Nie udało się wczytać więcej';

  @override
  String get categoryOpenFailed =>
      'Żadna aplikacja nie może otworzyć tego pliku.';

  @override
  String get categoryNoAccessBody =>
      'Zezwól na dostęp, aby wyświetlić zdjęcia i filmy według rozmiaru.';

  @override
  String get categoryAudioNoAccessTitle => 'Brak dostępu do dźwięku';

  @override
  String get categoryAudioNoAccessBody =>
      'Tylko dla tej listy. Reszta aplikacji działa normalnie.';

  @override
  String get categoryEmptyAudioTitle => 'Brak plików dźwiękowych';

  @override
  String get categoryEmptyAudioBody =>
      'Pliki dźwiękowe z tego telefonu pojawią się tutaj.';

  @override
  String get categoryItemAudio => 'Plik dźwiękowy';

  @override
  String get trashSelectAll => 'Zaznacz wszystko';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono $count elementu',
      many: 'Zaznaczono $count elementów',
      few: 'Zaznaczono $count elementy',
      one: 'Zaznaczono $count element',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Zaznaczone elementy';

  @override
  String get trashRestoreButton => 'Przywróć';

  @override
  String get trashActionsButton => 'Usuń lub przywróć';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Trwale usunięto $count elementu',
      many: 'Trwale usunięto $count elementów',
      few: 'Trwale usunięto $count elementy',
      one: 'Trwale usunięto $count element',
    );
    return '$_temp0 · zwolniono $size';
  }

  @override
  String get trashDeleteFailed =>
      'Nie udało się usunąć. Lista została odczytana ponownie.';

  @override
  String get historyFreedNote =>
      'zwolniono przez trwałe usunięcie. Przeniesienie do kosza nie jest liczone.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · zwolniono $size';
  }

  @override
  String get historyEmptyTitle => 'Nie było jeszcze czyszczenia';

  @override
  String get historyEmptyBody =>
      'Każde usunięcie i przywrócenie jest zapisywane tutaj.';

  @override
  String get historyErrorTitle => 'Nie udało się odczytać historii';

  @override
  String get historyErrorBody => 'Twoje zdjęcia nie ucierpiały.';

  @override
  String get settingsPolicyOffline =>
      'Brak sieci, więc nie można otworzyć polityki prywatności.';

  @override
  String get settingsAdChoices => 'Ustawienia prywatności reklam';

  @override
  String get settingsAdChoicesOffline =>
      'Brak sieci, więc nie można otworzyć ustawień prywatności reklam.';

  @override
  String get languageTitle => 'Język';

  @override
  String get languageSystem => 'Domyślny systemowy';

  @override
  String get translationReportTitle => 'Zgłoś błąd tłumaczenia';

  @override
  String get translationReportSubject => 'Błąd tłumaczenia w KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Ekran:\n\nBłędny tekst:\n\nLepszy tekst:\n\n---\nJęzyk aplikacji: $language\nWersja aplikacji: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Jednorazowy zakup, bez subskrypcji.';

  @override
  String get proColFeature => 'Funkcja';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Wliczone';

  @override
  String get proFeatureAnalysis => 'Analiza miejsca, What-if, powody';

  @override
  String get proFeatureDuplicates => 'Duplikaty i zdjęcia seryjne';

  @override
  String get proFeatureSimilar => 'Podobne zdjęcia w całej bibliotece';

  @override
  String get proFeatureAds => 'Reklamy';

  @override
  String get proNotIncluded => 'Niedostępne';

  @override
  String get proAdsFree => 'Tak';

  @override
  String get proAdsPro => 'Nie';

  @override
  String proBuyButton(String price) {
    return 'Kup jednorazowo · $price';
  }

  @override
  String get proPriceLoading => 'Pobieranie ceny…';

  @override
  String get proPriceError =>
      'Nie udało się pobrać ceny. Sprawdź połączenie z siecią.';

  @override
  String get proPending =>
      'Zakup oczekuje. Pro odblokuje się po potwierdzeniu przez Google Play.';

  @override
  String get proNotFound => 'Nie znaleziono zakupu na tym koncie.';

  @override
  String get proRestoreFailed =>
      'Nie można połączyć się z Google Play. Spróbuj ponownie.';

  @override
  String get proBuyFailed =>
      'Nie udało się dokończyć zakupu. Spróbuj ponownie.';

  @override
  String get proSuccessTitle => 'KeepSift Pro jest włączony';

  @override
  String get proSuccessBody => 'Reklamy są wyłączone.';

  @override
  String get proContinue => 'Dalej';

  @override
  String get proRestoreButton => 'Przywróć zakup';

  @override
  String get proClose => 'Zamknij';

  @override
  String get settingsProSubtitle => 'Bez reklam, jednorazowy zakup';

  @override
  String get settingsProOwned => 'Odblokowano. Bez reklam.';

  @override
  String get settingsProPending => 'Oczekiwanie na potwierdzenie z Google Play';

  @override
  String get proRestoredSnack => 'Przywrócono Pro';

  @override
  String get settingsSensitivityTitle => 'Czułość podobnych zdjęć';

  @override
  String get settingsSensitivityBody => 'Surowsze ustawienie to mniej pomyłek.';

  @override
  String get settingsSensitivityLabel => 'Czułość';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Kompresuj zdjęcia';

  @override
  String get compressLevelLabel => 'Poziom kompresji';

  @override
  String get compressLevelSafe => 'Bezpieczny';

  @override
  String get compressLevelBalanced => 'Zrównoważony';

  @override
  String get compressLevelMax => 'Maksymalny';

  @override
  String get compressDescSafe =>
      'Zachowuje pełną rozdzielczość, datę i szczegóły każdego zdjęcia.';

  @override
  String get compressDescBalanced =>
      'Umiarkowanie zmniejsza rozmiar i zachowuje datę oraz szczegóły każdego zdjęcia.';

  @override
  String get compressDescMax =>
      'Tworzy najmniejsze pliki i zachowuje datę oraz szczegóły każdego zdjęcia. Drobne detale mogą stać się mniej ostre.';

  @override
  String get compressFilterLabel => 'Stan kompresji';

  @override
  String get compressFilterNot => 'Nieskompresowane';

  @override
  String get compressFilterDone => 'Skompresowane';

  @override
  String get compressDoneNote =>
      'Obejmuje skompresowane oryginały i ich kopie. Nie można ich skompresować ponownie.';

  @override
  String get compressBadge => 'Skompresowane';

  @override
  String compressPhotoDone(int position) {
    return 'Zdjęcie $position, skompresowane';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → około $after';
  }

  @override
  String get compressKept => 'Twoje oryginalne zdjęcia pozostają nietknięte.';

  @override
  String get compressPick => 'Wybierz zdjęcia, aby zobaczyć szacunek.';

  @override
  String get compressEstimating =>
      'Kompresowanie kilku zdjęć na potrzeby szacunku…';

  @override
  String get compressEstimateFailed => 'Nie udało się oszacować oszczędności.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kompresuj $count zdjęcia',
      many: 'Kompresuj $count zdjęć',
      few: 'Kompresuj $count zdjęcia',
      one: 'Kompresuj $count zdjęcie',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Trwa skanowanie. Skompresujesz po jego zakończeniu.';

  @override
  String get compressNoLocation =>
      'Skompresowane kopie nie zachowają miejsca wykonania zdjęcia, ponieważ odczyt lokalizacji w zdjęciach nie jest dozwolony.';

  @override
  String get compressAllow => 'Zezwól';

  @override
  String get compressEmptyTitle => 'Brak zdjęć do skompresowania';

  @override
  String get compressEmptyBody =>
      'Twoje zdjęcia są już małe lub dostęp nie jest dozwolony.';

  @override
  String get compressAllDoneTitle => 'Nie ma już zdjęć do skompresowania';

  @override
  String get compressAllDoneBody =>
      'Skompresowane zdjęcia są w sekcji Skompresowane.';

  @override
  String get compressViewDone => 'Pokaż skompresowane zdjęcia';

  @override
  String get compressErrorTitle => 'Nie udało się odczytać zdjęć';

  @override
  String get compressErrorBody =>
      'Żaden plik nie został utworzony ani usunięty.';

  @override
  String get compressBusy =>
      'Trwa skanowanie. Spróbuj ponownie po jego zakończeniu.';

  @override
  String get compressStartFailed =>
      'Nie udało się rozpocząć kompresji. Spróbuj ponownie.';

  @override
  String get compressRunTitle => 'Kompresowanie';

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
  String get compressPreparing => 'Przygotowywanie';

  @override
  String get compressProgressLabel => 'Postęp kompresji';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utworzono $count skompresowanej kopii',
      many: 'Utworzono $count skompresowanych kopii',
      few: 'Utworzono $count skompresowane kopie',
      one: 'Utworzono $count skompresowaną kopię',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Zapisano w Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Skompresowano $done zdjęcia, ',
      many: 'Skompresowano $done zdjęć, ',
      few: 'Skompresowano $done zdjęcia, ',
      one: 'Skompresowano $done zdjęcie, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: 'pominięto $skipped',
      many: 'pominięto $skipped',
      few: 'pominięto $skipped',
      one: 'pominięto $skipped',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się odczytać $count zdjęcia.',
      many: 'Nie udało się odczytać $count zdjęć.',
      few: 'Nie udało się odczytać $count zdjęć.',
      one: 'Nie udało się odczytać $count zdjęcia.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count zdjęcia jest już wystarczająco małe; kompresja nic więcej nie da.',
      many:
          '$count zdjęć jest już wystarczająco małych; kompresja nic więcej nie da.',
      few:
          '$count zdjęcia są już wystarczająco małe; kompresja nic więcej nie da.',
      one:
          '$count zdjęcie jest już wystarczająco małe; kompresja nic więcej nie da.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zatrzymano po $count zdjęcia',
      many: 'Zatrzymano po $count zdjęciach',
      few: 'Zatrzymano po $count zdjęciach',
      one: 'Zatrzymano po $count zdjęciu',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Brak miejsca po $count zdjęcia',
      many: 'Brak miejsca po $count zdjęciach',
      few: 'Brak miejsca po $count zdjęciach',
      one: 'Brak miejsca po $count zdjęciu',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utworzonej kopii zostaje zachowane.',
      many: '$count utworzonych kopii zostaje zachowanych.',
      few: '$count utworzone kopie zostają zachowane.',
      one: 'Utworzona kopia zostaje zachowana.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Przenieś oryginały do kosza, a potem usuń je trwale, aby zwolnić miejsce.';

  @override
  String get compressResultNoAccess => 'Dostęp do zdjęć został cofnięty.';

  @override
  String get compressResultFailed => 'Podczas kompresji coś poszło nie tak.';

  @override
  String get compressResultOriginals => 'Oryginały, nietknięte';

  @override
  String get compressResultCopies => 'Nowe kopie';

  @override
  String compressResultExtra(String size) {
    return 'Zajęte miejsce wzrosło o $size. Zmniejszy się dopiero po trwałym usunięciu oryginałów.';
  }

  @override
  String get compressTrashOriginalsButton => 'Przenieś oryginały do kosza';

  @override
  String get compressKeepOriginalsButton => 'Zachowaj oryginały';

  @override
  String get compressCopiesGone =>
      'Skompresowane kopie zniknęły lub się zmieniły, więc oryginały zostają.';

  @override
  String get compressNoSpaceTitle => 'Za mało miejsca na kopie';

  @override
  String get compressNoSpaceBody =>
      'Oryginały pozostają nietknięte. Zwolnij trochę miejsca i spróbuj ponownie.';

  @override
  String get compressFailedTitle => 'Nie udało się skompresować zdjęć';

  @override
  String get compressFailedBody =>
      'Oryginały pozostają nietknięte. Nie utworzono żadnej kopii.';

  @override
  String get compressNoAccessBody =>
      'Dostęp do zdjęć został cofnięty. Oryginały pozostają nietknięte.';

  @override
  String get compressAllSmallTitle => 'Zdjęcia są już wystarczająco małe';

  @override
  String get compressAllSmallBody =>
      'Kompresja nie zwolniłaby miejsca, więc nie utworzono żadnej kopii. Oryginały pozostają nietknięte.';

  @override
  String get homeToolsTitle => 'Narzędzia';

  @override
  String get proFeatureCompress =>
      'Kompresuj zdjęcia, aby zaoszczędzić miejsce';
}
