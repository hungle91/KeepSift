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
  String get reasonKeepFavorite => 'Сохраняемый снимок в избранном.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Сохраняемый снимок — оригинал в папке $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'У сохраняемого снимка самое высокое разрешение.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Сохраняемый снимок самый чёткий, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Сохраняемый снимок самый большой, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Сохраняемый снимок — самая ранняя копия.';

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
  String get homeNoAccessTitle => 'Нет доступа к фото';

  @override
  String get homeNoAccessBody =>
      'Разрешите доступ, чтобы находить дубликаты. Фото не покидают телефон.';

  @override
  String get homeNoAccessButton => 'Разрешить доступ';

  @override
  String get audioNotGrantedNote =>
      'Доступ к аудио не разрешён, поэтому эта часть входит в «Приложения, система и прочее».';

  @override
  String get viewProgressButton => 'Смотреть прогресс';
}
