// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Сканировать';

  @override
  String get navHome => 'Главная';

  @override
  String get navTrash => 'Корзина';

  @override
  String get navSettings => 'Настройки';

  @override
  String get reasonGroupExact => 'Совпадают побайтно.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count похожего снимка.',
      many: '$count похожих снимков.',
      few: '$count похожих снимка.',
      one: '$count похожий снимок.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Оставляемый снимок в избранном.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Оставляемый снимок — оригинал в папке $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'У оставляемого снимка самое высокое разрешение.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Оставляемый снимок самый чёткий, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Оставляемый снимок самый большой, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Оставляемый снимок — самая ранняя копия.';

  @override
  String sizeBytes(String value) {
    return '$value Б';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value кБ';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value МБ';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value ГБ';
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
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунду',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минуту',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count снимка сделано за ',
      many: '$count снимков сделано за ',
      few: '$count снимка сделаны за ',
      one: '$count снимок сделан за ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return 'Свободно $size';
  }

  @override
  String storageUsed(String used, String total) {
    return 'Занято $used из $total';
  }

  @override
  String get categoryImages => 'Фото';

  @override
  String get categoryVideos => 'Видео';

  @override
  String get categoryAudio => 'Аудио';

  @override
  String get categoryOther => 'Приложения, система и другое';

  @override
  String get categoryNoPermission => 'Нет разрешения';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Фото $images, видео $videos, аудио $audio, другое $other, свободно $free';
  }

  @override
  String get rulerAudioNotMeasured => 'не измерено';

  @override
  String get storageErrorBanner =>
      'Не удалось прочитать данные о памяти. Показаны последние значения.';

  @override
  String get storageErrorTitle => 'Не удалось прочитать память';

  @override
  String get storageErrorBody =>
      'При чтении памяти телефона произошла ошибка. Повторите попытку.';

  @override
  String get retryButton => 'Повторить';

  @override
  String get loadingLabel => 'Загрузка';

  @override
  String get scanTitle => 'Сканирование';

  @override
  String get scanPreparing => 'Подготовка';

  @override
  String get scanStageIndexing => 'Индексация библиотеки';

  @override
  String get scanStageQuickHash => 'Сравнение содержимого';

  @override
  String get scanStageFullHash => 'Подтверждение одинаковых фото';

  @override
  String get scanStageBurst => 'Поиск серийных снимков';

  @override
  String get scanStageAnalyze => 'Анализ каждого фото';

  @override
  String get scanStageCompare => 'Сравнение всей библиотеки';

  @override
  String get scanBackgroundNotify =>
      'Можно уйти с этого экрана. Сканирование продолжится, ход будет виден в уведомлении.';

  @override
  String get scanBackground =>
      'Можно уйти с этого экрана. Сканирование продолжится.';

  @override
  String get scanNotifyButton => 'Показывать ход в уведомлении';

  @override
  String get scanCancelButton => 'Отмена';

  @override
  String get scanNotificationTitle => 'Сканирование фото';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Ход сканирования';

  @override
  String get compressNotificationTitle => 'Сжатие фото';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Ход сжатия';

  @override
  String get compressCancelButton => 'Отмена';

  @override
  String get scanErrorTitle => 'Сканирование остановлено';

  @override
  String get scanNoAccessBody => 'Доступ к фото отозван. Ничего не удалено.';

  @override
  String get scanFailedBody =>
      'При сканировании произошла ошибка. Ничего не удалено.';

  @override
  String get scanGrantAccessButton => 'Разрешить доступ снова';

  @override
  String get scanProgressLabel => 'Ход сканирования';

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
  String get onboardingTitle => 'Узнайте, почему телефон заполнен';

  @override
  String get onboardingPermissionTitle => 'Нужен доступ к фото и видео';

  @override
  String get onboardingPermissionBody =>
      'Чтобы измерить место и найти дубликаты.';

  @override
  String get onboardingPrivacyTitle => 'Фото не покидают телефон';

  @override
  String get onboardingPrivacyBody => 'Весь анализ выполняется на телефоне.';

  @override
  String get onboardingControlTitle => 'Вы решаете, что удалить';

  @override
  String get onboardingControlBody =>
      'Ничего не удаляется без вашего подтверждения.';

  @override
  String get onboardingAnalyticsTitle => 'Отправлять анонимные данные';

  @override
  String get onboardingAnalyticsBody =>
      'Число запусков и ошибки, без имён файлов и фото.';

  @override
  String get onboardingPolicyLink => 'Политика конфиденциальности';

  @override
  String get onboardingLater => 'Позже';

  @override
  String get onboardingAllow => 'Разрешить доступ к фото и видео';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count группы дубликатов · $size',
      many: '$count групп дубликатов · $size',
      few: '$count группы дубликатов · $size',
      one: '$count группа дубликатов · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Результат последнего сканирования';

  @override
  String suggestionTrashTitle(String size) {
    return 'В корзине $size';
  }

  @override
  String get suggestionTrashBody =>
      'Занимает место, пока вы не очистите корзину';

  @override
  String get neverScannedTitle => 'Сканирование ещё не выполнялось';

  @override
  String get neverScannedBody =>
      'Отсканируйте, чтобы найти дубликаты и серийные снимки. Фото не покидают устройство.';

  @override
  String get noDuplicatesTitle => 'Дубликатов не найдено';

  @override
  String get noDuplicatesBody =>
      'Последнее сканирование не нашло дубликатов и серийных снимков.';

  @override
  String get limitedAccessBanner =>
      'Вы разрешили доступ только к части фото. Цифры и результаты сканирования неполные.';

  @override
  String get limitedAccessAllowAll => 'Разрешить все';

  @override
  String get resultsTitle => 'Результаты сканирования';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'можно освободить из $count группы',
      many: 'можно освободить из $count групп',
      few: 'можно освободить из $count групп',
      one: 'можно освободить из $count группы',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пропущено $count нечитаемого элемента',
      many: 'пропущено $count нечитаемых элементов',
      few: 'пропущено $count нечитаемых элемента',
      one: 'пропущен $count нечитаемый элемент',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Просмотрено $count снимка',
      many: 'Просмотрено $count снимков',
      few: 'Просмотрено $count снимка',
      one: 'Просмотрен $count снимок',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Фильтр групп';

  @override
  String get filterAll => 'Все';

  @override
  String get filterExact => '100% одинаковые';

  @override
  String get filterBurst => 'Серийные снимки';

  @override
  String get filterSimilar => 'Похожие';

  @override
  String groupTitleExact(String size) {
    return '100% одинаковые · освободит $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Серийные снимки · освободит $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Похожие · освободит $size';
  }

  @override
  String get groupSelectLabel => 'Выбрать все снимки, кроме оставляемого';

  @override
  String get thumbKeep => 'Оставить';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Снимок $position, остаётся, не выбран',
      'selected': 'Снимок $position, выбран',
      'other': 'Снимок $position, не выбран',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать ещё $count снимка',
      many: 'Показать ещё $count снимков',
      few: 'Показать ещё $count снимка',
      one: 'Показать ещё $count снимок',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Дубликаты снимков не найдены';

  @override
  String get resultsHomeButton => 'Назад на главную';

  @override
  String get adLabel => 'Реклама';

  @override
  String get resultsErrorBody =>
      'Не удалось прочитать результат сканирования. Ничего не удалено.';

  @override
  String get resultsRescanButton => 'Сканировать снова';

  @override
  String get resultsFilterEmptyExact => 'Больше нет одинаковых групп';

  @override
  String get resultsFilterEmptyBurst => 'Больше нет групп серийных снимков';

  @override
  String get resultsFilterEmptyBody => 'Остальные группы на месте.';

  @override
  String get resultsShowAll => 'Показать все';

  @override
  String get resultsSimilarButton => 'Найти похожие снимки в библиотеке';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count элемента',
      many: 'Выбрано $count элементов',
      few: 'Выбрано $count элемента',
      one: 'Выбран $count элемент',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Найти похожие снимки в библиотеке · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Элементы в корзине продолжают занимать $size, пока вы не удалите их навсегда.';
  }

  @override
  String get similarTitle => 'Похожие снимки';

  @override
  String get whatIfTrashButton =>
      'Переместить в корзину · отмена в течение 30 дней';

  @override
  String similarSummary(String groups) {
    return '$groups. Пока ничего не выбрано.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Удалить навсегда · сразу освободить $size';
  }

  @override
  String get similarEmptyTitle => 'Похожие снимки не найдены';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очистить $count элемента',
      many: 'Очистить $count элементов',
      few: 'Очистить $count элемента',
      one: 'Очистить $count элемент',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Назад к результатам';

  @override
  String get whatIfBarLabel => 'Выбранные элементы';

  @override
  String get whatIfClose => 'Закрыть';

  @override
  String get homeNoAccessTitle => 'Нет доступа к фото';

  @override
  String get homeNoAccessBody =>
      'Разрешите доступ, чтобы находить дубликаты. Фото не покидают телефон.';

  @override
  String get homeNoAccessButton => 'Разрешить доступ';

  @override
  String get audioNotGrantedNote =>
      'Доступ к аудио не разрешён, поэтому эта часть входит в «Приложения, система и другое».';

  @override
  String get viewProgressButton => 'Смотреть прогресс';

  @override
  String otherSheetTitle(String size) {
    return 'Приложения, система и другое · $size';
  }

  @override
  String get otherSheetIntro =>
      'Это часть занятого места, оставшаяся после вычета фото, видео и аудио. Сюда входят:';

  @override
  String get otherSheetApps => 'Приложения и их данные';

  @override
  String get otherSheetSystem => 'Операционная система';

  @override
  String get otherSheetFiles => 'Документы и другие файлы';

  @override
  String get otherSheetNoListing =>
      'KeepSift не запрашивает разрешение на просмотр этой части.';

  @override
  String get otherSheetLimitedWarning =>
      'Здесь всё ещё учтены фото и аудио, которые приложение не может видеть.';

  @override
  String get otherSheetPhotosWarning =>
      'Здесь всё ещё учтены фото и видео, которые приложение не может видеть.';

  @override
  String get otherSheetAudioWarning =>
      'Здесь всё ещё учтено аудио, которое приложение не может видеть.';

  @override
  String get otherSheetGotIt => 'Понятно';

  @override
  String compareTitle(int position, int total) {
    return 'Сравнение · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Фото';

  @override
  String get comparePrevious => 'Предыдущее фото';

  @override
  String get compareNext => 'Следующее фото';

  @override
  String get compareErrorTitle => 'Не удалось открыть фото';

  @override
  String get compareErrorBody => 'Файл мог быть удалён или повреждён.';

  @override
  String get compareBack => 'Назад';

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
      other: '$count фото',
      many: '$count фото',
      few: '$count фото',
      one: '$count фото',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Группа фото';

  @override
  String get groupKeepThis => 'Оставить это фото';

  @override
  String groupSelectPhoto(int position) {
    return 'Выбрать фото $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Открыть фото $position, оставлено',
      'other': 'Открыть фото $position',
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
  String get groupEmptyTitle => 'Этой группы больше нет';

  @override
  String get groupEmptyBody => 'Фото удалены или изменены в другом месте.';

  @override
  String get groupEmptyButton => 'К результатам';

  @override
  String get groupErrorTitle => 'Не удалось прочитать группу';

  @override
  String get groupErrorBody => 'Ничего не удалено.';

  @override
  String get compareKeepLower => 'Оставить вместо него нижнее фото';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента перемещены в корзину',
      many: '$count элементов перемещены в корзину',
      few: '$count элемента перемещены в корзину',
      one: '$count элемент перемещён в корзину',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Место освободится, только когда вы очистите корзину, или не позже чем через 30 дней.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Перемещено $done элемента, ',
      many: 'Перемещено $done элементов, ',
      few: 'Перемещено $done элемента, ',
      one: 'Перемещён $done элемент, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'осталось $left',
      many: 'осталось $left',
      few: 'осталось $left',
      one: 'остался $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента не удалось переместить, они остались на месте.',
      many: '$count элементов не удалось переместить, они остались на месте.',
      few: '$count элемента не удалось переместить, они остались на месте.',
      one: '$count элемент не удалось переместить, он остался на месте.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Освобождено сразу';

  @override
  String get cleanupHeldInTrash => 'Занято в корзине';

  @override
  String get cleanupEmptyTrashButton => 'Очистить корзину';

  @override
  String get cleanupUndoButton => 'Отменить';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторить для $count элемента',
      many: 'Повторить для $count элементов',
      few: 'Повторить для $count элементов',
      one: 'Повторить для $count элемента',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Готово';

  @override
  String get cleanupTrashing => 'Перемещение в корзину';

  @override
  String get cleanupTrashFailed =>
      'Ничего не перемещено в корзину. Повторите попытку.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента удалены навсегда',
      many: '$count элементов удалены навсегда',
      few: '$count элемента удалены навсегда',
      one: '$count элемент удалён навсегда',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return 'Свободно $free из $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Удалено $done элемента, ',
      many: 'Удалено $done элементов, ',
      few: 'Удалено $done элемента, ',
      one: 'Удалён $done элемент, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'осталось $left',
      many: 'осталось $left',
      few: 'осталось $left',
      one: 'остался $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента не удалось удалить, они остались на месте.',
      many: '$count элементов не удалось удалить, они остались на месте.',
      few: '$count элемента не удалось удалить, они остались на месте.',
      one: '$count элемент не удалось удалить, он остался на месте.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Удаление';

  @override
  String get cleanupDeleteFailed =>
      'При удалении произошла ошибка. Повторите сканирование, чтобы обновить список.';

  @override
  String get cleanupRestoring => 'Восстановление';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Восстановлено $count элемента',
      many: 'Восстановлено $count элементов',
      few: 'Восстановлено $count элемента',
      one: 'Восстановлен $count элемент',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Восстановлено $done элемента, ',
      many: 'Восстановлено $done элементов, ',
      few: 'Восстановлено $done элемента, ',
      one: 'Восстановлен $done элемент, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left осталось в корзине',
      many: '$left осталось в корзине',
      few: '$left осталось в корзине',
      one: '$left остался в корзине',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Не удалось восстановить. Элементы остались в корзине.';

  @override
  String get trashHeldNote =>
      'в корзине и всё ещё занимает место. Система удалит это навсегда не позже чем через 30 дней.';

  @override
  String get historyTitle => 'История очистки';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'осталось $days дня',
      many: 'осталось $days дней',
      few: 'осталось $days дня',
      one: 'остался $days день',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Фото';

  @override
  String get trashItemVideo => 'Видео';

  @override
  String get trashEmptyTitle => 'Корзина пуста';

  @override
  String get trashEmptyBody =>
      'Перемещённые сюда элементы можно восстановить в течение 30 дней.';

  @override
  String get trashErrorTitle => 'Не удалось прочитать корзину';

  @override
  String get trashErrorBody => 'Ничего не изменилось.';

  @override
  String get trashNoAccessTitle => 'Нет доступа к фото и видео';

  @override
  String get trashNoAccessBody =>
      'Разрешите доступ, чтобы увидеть содержимое корзины и занятое место.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'По размеру, сначала самые большие.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Выбрать: $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Фото пока нет';

  @override
  String get categoryEmptyPhotosBody => 'Фото с этого телефона появятся здесь.';

  @override
  String get categoryEmptyVideosTitle => 'Видео пока нет';

  @override
  String get categoryEmptyVideosBody =>
      'Видео с этого телефона появятся здесь.';

  @override
  String get categoryErrorTitle => 'Не удалось прочитать список';

  @override
  String get categoryErrorBody => 'Повторите попытку чуть позже.';

  @override
  String get categoryMoreFailed => 'Не удалось загрузить ещё';

  @override
  String get categoryOpenFailed =>
      'Ни одно приложение не может открыть этот файл.';

  @override
  String get categoryNoAccessBody =>
      'Разрешите доступ, чтобы увидеть фото и видео по размеру.';

  @override
  String get categoryAudioNoAccessTitle => 'Нет доступа к аудио';

  @override
  String get categoryAudioNoAccessBody =>
      'Нужен только для этого списка. Остальные функции приложения работают как обычно.';

  @override
  String get categoryEmptyAudioTitle => 'Аудиофайлов пока нет';

  @override
  String get categoryEmptyAudioBody =>
      'Аудиофайлы с этого телефона появятся здесь.';

  @override
  String get categoryItemAudio => 'Аудиофайл';

  @override
  String get trashSelectAll => 'Выбрать все';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count элемента',
      many: 'Выбрано $count элементов',
      few: 'Выбрано $count элемента',
      one: 'Выбран $count элемент',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Выбранные элементы';

  @override
  String get trashRestoreButton => 'Восстановить';

  @override
  String get trashActionsButton => 'Удалить или восстановить';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента удалены навсегда',
      many: '$count элементов удалены навсегда',
      few: '$count элемента удалены навсегда',
      one: '$count элемент удалён навсегда',
    );
    return '$_temp0 · освобождено $size';
  }

  @override
  String get trashDeleteFailed => 'Не удалось удалить. Список прочитан заново.';

  @override
  String get historyFreedNote =>
      'освобождено при удалении навсегда. Перемещение в корзину не учитывается.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · освобождено $size';
  }

  @override
  String get historyEmptyTitle => 'Очисток ещё не было';

  @override
  String get historyEmptyBody =>
      'Каждое удаление и восстановление записывается здесь.';

  @override
  String get historyErrorTitle => 'Не удалось прочитать историю';

  @override
  String get historyErrorBody => 'Ваши фотографии не затронуты.';

  @override
  String get settingsPolicyOffline =>
      'Нет сети, поэтому политику конфиденциальности пока не открыть.';

  @override
  String get settingsAdChoices => 'Настройки конфиденциальности рекламы';

  @override
  String get settingsAdChoicesOffline =>
      'Нет сети, поэтому настройки конфиденциальности рекламы пока не открыть.';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get translationReportTitle => 'Сообщить об ошибке перевода';

  @override
  String get translationReportSubject => 'Ошибка перевода в KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Экран:\n\nНеверный текст:\n\nКак лучше:\n\n---\nЯзык приложения: $language\nВерсия приложения: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Разовая покупка, без подписки.';

  @override
  String get proColFeature => 'Функция';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Включено';

  @override
  String get proFeatureAnalysis => 'Анализ памяти, What-if, причины';

  @override
  String get proFeatureDuplicates => 'Дубликаты и серийные снимки';

  @override
  String get proFeatureSimilar => 'Похожие снимки во всей библиотеке';

  @override
  String get proFeatureAds => 'Реклама';

  @override
  String get proNotIncluded => 'Не входит';

  @override
  String get proAdsFree => 'Да';

  @override
  String get proAdsPro => 'Нет';

  @override
  String proBuyButton(String price) {
    return 'Купить один раз · $price';
  }

  @override
  String get proPriceLoading => 'Получение цены…';

  @override
  String get proPriceError =>
      'Не удалось получить цену. Проверьте подключение к сети.';

  @override
  String get proPending =>
      'Покупка в обработке. Pro включится, когда Google Play подтвердит.';

  @override
  String get proNotFound => 'На этом аккаунте покупок не найдено.';

  @override
  String get proRestoreFailed =>
      'Не удалось связаться с Google Play. Повторите попытку.';

  @override
  String get proBuyFailed => 'Не удалось завершить покупку. Повторите попытку.';

  @override
  String get proSuccessTitle => 'KeepSift Pro включён';

  @override
  String get proSuccessBody => 'Реклама отключена.';

  @override
  String get proContinue => 'Продолжить';

  @override
  String get proRestoreButton => 'Восстановить покупку';

  @override
  String get proClose => 'Закрыть';

  @override
  String get settingsProSubtitle => 'Без рекламы, разовая покупка';

  @override
  String get settingsProOwned => 'Включено. Без рекламы.';

  @override
  String get settingsProPending => 'Ожидание подтверждения Google Play';

  @override
  String get proRestoredSnack => 'Pro восстановлен';

  @override
  String get settingsSensitivityTitle => 'Чувствительность: похожие снимки';

  @override
  String get settingsSensitivityBody => 'Строже — меньше ошибок.';

  @override
  String get settingsSensitivityLabel => 'Чувствительность';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Сжать фото';

  @override
  String get compressLevelLabel => 'Уровень сжатия';

  @override
  String get compressLevelSafe => 'Безопасный';

  @override
  String get compressLevelBalanced => 'Баланс';

  @override
  String get compressLevelMax => 'Максимальный';

  @override
  String get compressDescSafe =>
      'Сохраняет полное разрешение, дату и детали каждого фото.';

  @override
  String get compressDescBalanced =>
      'Умеренно уменьшает размер и сохраняет дату и детали каждого фото.';

  @override
  String get compressDescMax =>
      'Даёт самые маленькие файлы и сохраняет дату и детали каждого фото. Мелкие детали могут смягчиться.';

  @override
  String get compressFilterLabel => 'Состояние сжатия';

  @override
  String get compressFilterNot => 'Не сжаты';

  @override
  String get compressFilterDone => 'Сжаты';

  @override
  String get compressDoneNote =>
      'Включает сжатые оригиналы и их копии. Сжать их повторно нельзя.';

  @override
  String get compressBadge => 'Сжато';

  @override
  String compressPhotoDone(int position) {
    return 'Фото $position, сжато';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → примерно $after';
  }

  @override
  String get compressKept => 'Исходные фото остаются нетронутыми.';

  @override
  String get compressPick => 'Выберите фото, чтобы увидеть оценку.';

  @override
  String get compressEstimating => 'Сжимаем несколько фото для оценки…';

  @override
  String get compressEstimateFailed => 'Не удалось оценить экономию.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сжать $count фото',
      many: 'Сжать $count фото',
      few: 'Сжать $count фото',
      one: 'Сжать $count фото',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'Идёт сканирование. Сжать можно будет после него.';

  @override
  String get compressNoLocation =>
      'Сжатые копии не сохранят место съёмки, потому что чтение геопозиции в фото не разрешено.';

  @override
  String get compressAllow => 'Разрешить';

  @override
  String get compressEmptyTitle => 'Нет фото для сжатия';

  @override
  String get compressEmptyBody => 'Фото уже небольшие, или доступ не разрешён.';

  @override
  String get compressAllDoneTitle => 'Больше нет фото для сжатия';

  @override
  String get compressAllDoneBody => 'Сжатые фото находятся в разделе «Сжаты».';

  @override
  String get compressViewDone => 'Показать сжатые фото';

  @override
  String get compressErrorTitle => 'Не удалось прочитать фото';

  @override
  String get compressErrorBody => 'Ни один файл не был создан или удалён.';

  @override
  String get compressBusy => 'Идёт сканирование. Повторите после него.';

  @override
  String get compressStartFailed =>
      'Не удалось начать сжатие. Повторите попытку.';

  @override
  String get compressRunTitle => 'Идёт сжатие';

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
  String get compressPreparing => 'Подготовка';

  @override
  String get compressProgressLabel => 'Ход сжатия';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Создано $count сжатой копии',
      many: 'Создано $count сжатых копий',
      few: 'Создано $count сжатые копии',
      one: 'Создана $count сжатая копия',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Сохранено в Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Сжато $done фото, ',
      many: 'Сжато $done фото, ',
      few: 'Сжато $done фото, ',
      one: 'Сжато $done фото, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: 'пропущено $skipped',
      many: 'пропущено $skipped',
      few: 'пропущено $skipped',
      one: 'пропущено $skipped',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось прочитать $count фото.',
      many: 'Не удалось прочитать $count фото.',
      few: 'Не удалось прочитать $count фото.',
      one: 'Не удалось прочитать $count фото.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count фото уже достаточно маленькие; сжатие ничего не даст.',
      many: '$count фото уже достаточно маленькие; сжатие ничего не даст.',
      few: '$count фото уже достаточно маленькие; сжатие ничего не даст.',
      one: '$count фото уже достаточно маленькое; сжатие ничего не даст.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Остановлено после $count фото',
      many: 'Остановлено после $count фото',
      few: 'Остановлено после $count фото',
      one: 'Остановлено после $count фото',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Нет места после $count фото',
      many: 'Нет места после $count фото',
      few: 'Нет места после $count фото',
      one: 'Нет места после $count фото',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count созданной копии сохранены.',
      many: '$count созданных копий сохранены.',
      few: '$count созданные копии сохранены.',
      one: '$count созданная копия сохранена.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Переместите оригиналы в корзину, а затем удалите их навсегда, чтобы освободить место.';

  @override
  String get compressResultNoAccess => 'Доступ к фото отозван.';

  @override
  String get compressResultFailed => 'Во время сжатия произошла ошибка.';

  @override
  String get compressResultOriginals => 'Оригиналы без изменений';

  @override
  String get compressResultCopies => 'Новые копии';

  @override
  String compressResultExtra(String size) {
    return 'Теперь занято на $size больше. Место освободится, только когда оригиналы будут удалены навсегда.';
  }

  @override
  String get compressTrashOriginalsButton => 'Переместить оригиналы в корзину';

  @override
  String get compressKeepOriginalsButton => 'Оставить оригиналы';

  @override
  String get compressCopiesGone =>
      'Сжатые копии пропали или изменились, поэтому оригиналы остаются.';

  @override
  String get compressNoSpaceTitle => 'Недостаточно места для копий';

  @override
  String get compressNoSpaceBody =>
      'Оригиналы остаются нетронутыми. Освободите место и повторите попытку.';

  @override
  String get compressFailedTitle => 'Не удалось сжать фото';

  @override
  String get compressFailedBody =>
      'Оригиналы остаются нетронутыми. Ни одна копия не создана.';

  @override
  String get compressNoAccessBody =>
      'Доступ к фото отозван. Оригиналы остаются нетронутыми.';

  @override
  String get compressAllSmallTitle => 'Фото уже достаточно маленькие';

  @override
  String get compressAllSmallBody =>
      'Сжатие не сэкономит место, поэтому копии не созданы. Оригиналы остаются нетронутыми.';

  @override
  String get homeToolsTitle => 'Инструменты';

  @override
  String get proFeatureCompress => 'Сжатие фото для экономии места';
}
