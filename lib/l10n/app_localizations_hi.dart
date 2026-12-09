// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'स्कैन करें';

  @override
  String get navHome => 'होम';

  @override
  String get navTrash => 'ट्रैश';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get reasonGroupExact => 'बाइट-दर-बाइट एक जैसी।';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिलती-जुलती फ़ोटो।',
      one: '$count मिलती-जुलती फ़ोटो।',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'रखी गई फ़ोटो पसंदीदा है।';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'रखी गई फ़ोटो $bucket में मौजूद मूल फ़ोटो है।';
  }

  @override
  String get reasonKeepHighestResolution =>
      'रखी गई फ़ोटो का रिज़ॉल्यूशन सबसे ज़्यादा है।';

  @override
  String reasonKeepSharpest(String size) {
    return 'रखी गई फ़ोटो सबसे साफ़ है, $size।';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'रखी गई फ़ोटो सबसे बड़ी है, $size।';
  }

  @override
  String get reasonKeepEarliest => 'रखी गई फ़ोटो सबसे पुरानी कॉपी है।';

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
      seconds,
      locale: localeName,
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours घंटे',
      one: '$hours घंटे',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' में ली गईं।',
      one: ' में ली गई।',
    );
    return '$count फ़ोटो $_temp0$_temp1';
  }

  @override
  String storageFree(String size) {
    return '$size खाली';
  }

  @override
  String storageUsed(String used, String total) {
    return '$total में से $used उपयोग में';
  }

  @override
  String get categoryImages => 'फ़ोटो';

  @override
  String get categoryVideos => 'वीडियो';

  @override
  String get categoryAudio => 'ऑडियो';

  @override
  String get categoryOther => 'ऐप्स, सिस्टम और अन्य';

  @override
  String get categoryNoPermission => 'अनुमति नहीं दी गई';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'फ़ोटो $images, वीडियो $videos, ऑडियो $audio, अन्य $other, खाली $free';
  }

  @override
  String get rulerAudioNotMeasured => 'मापा नहीं गया';

  @override
  String get storageErrorBanner =>
      'स्टोरेज पढ़ा नहीं जा सका। पिछली संख्याएँ दिखाई जा रही हैं।';

  @override
  String get storageErrorTitle => 'स्टोरेज पढ़ा नहीं जा सका';

  @override
  String get storageErrorBody =>
      'फ़ोन का स्टोरेज पढ़ते समय कुछ गड़बड़ हुई। फिर से कोशिश करें।';

  @override
  String get retryButton => 'फिर से कोशिश करें';

  @override
  String get loadingLabel => 'लोड हो रहा है';

  @override
  String get scanTitle => 'स्कैन हो रहा है';

  @override
  String get scanPreparing => 'तैयारी हो रही है';

  @override
  String get scanStageIndexing => 'लाइब्रेरी का इंडेक्स बन रहा है';

  @override
  String get scanStageQuickHash => 'सामग्री की तुलना';

  @override
  String get scanStageFullHash => 'एक जैसी फ़ोटो की पुष्टि';

  @override
  String get scanStageBurst => 'लगातार खींची गई फ़ोटो खोजना';

  @override
  String get scanStageAnalyze => 'हर फ़ोटो का विश्लेषण';

  @override
  String get scanStageCompare => 'पूरी लाइब्रेरी की तुलना';

  @override
  String get scanBackgroundNotify =>
      'आप इस स्क्रीन से बाहर जा सकते हैं। स्कैन चलता रहेगा और सूचना में दिखेगा।';

  @override
  String get scanBackground =>
      'आप इस स्क्रीन से बाहर जा सकते हैं। स्कैन चलता रहेगा।';

  @override
  String get scanNotifyButton => 'सूचना में प्रगति दिखाएँ';

  @override
  String get scanCancelButton => 'रद्द करें';

  @override
  String get scanNotificationTitle => 'फ़ोटो स्कैन हो रही हैं';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'स्कैन की प्रगति';

  @override
  String get compressNotificationTitle => 'फ़ोटो कंप्रेस हो रही हैं';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'कंप्रेस होने की प्रगति';

  @override
  String get compressCancelButton => 'रद्द करें';

  @override
  String get scanErrorTitle => 'स्कैन रुक गया';

  @override
  String get scanNoAccessBody =>
      'फ़ोटो देखने की अनुमति हटा दी गई। कुछ भी नहीं हटाया गया।';

  @override
  String get scanFailedBody =>
      'स्कैन के दौरान कोई गड़बड़ी हुई। कुछ भी नहीं हटाया गया।';

  @override
  String get scanGrantAccessButton => 'अनुमति फिर से दें';

  @override
  String get scanProgressLabel => 'स्कैन की प्रगति';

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
  String get onboardingTitle => 'जानें आपका फ़ोन क्यों भरा है';

  @override
  String get onboardingPermissionTitle => 'फ़ोटो और वीडियो की अनुमति चाहिए';

  @override
  String get onboardingPermissionBody => 'जगह मापने और डुप्लिकेट खोजने के लिए।';

  @override
  String get onboardingPrivacyTitle => 'फ़ोटो फ़ोन से बाहर नहीं जातीं';

  @override
  String get onboardingPrivacyBody => 'पूरा विश्लेषण फ़ोन पर ही होता है।';

  @override
  String get onboardingControlTitle => 'क्या हटाना है, यह आप तय करते हैं';

  @override
  String get onboardingControlBody => 'आपकी पुष्टि के बिना कुछ भी नहीं हटता।';

  @override
  String get onboardingAnalyticsTitle => 'गुमनाम डेटा भेजें';

  @override
  String get onboardingAnalyticsBody =>
      'उपयोग की गिनती और त्रुटियाँ, फ़ाइल नाम या फ़ोटो नहीं।';

  @override
  String get onboardingPolicyLink => 'गोपनीयता नीति';

  @override
  String get onboardingLater => 'बाद में';

  @override
  String get onboardingAllow => 'फ़ोटो और वीडियो की अनुमति दें';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लिकेट फ़ोटो समूह · $size',
      one: '$count डुप्लिकेट फ़ोटो समूह · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'पिछले स्कैन का परिणाम';

  @override
  String suggestionTrashTitle(String size) {
    return 'ट्रैश में $size है';
  }

  @override
  String get suggestionTrashBody => 'हमेशा के लिए हटाने तक यह जगह घेरता रहेगा';

  @override
  String get neverScannedTitle => 'अभी तक स्कैन नहीं हुआ';

  @override
  String get neverScannedBody =>
      'डुप्लिकेट और लगातार खींची गई फ़ोटो खोजने के लिए स्कैन करें। फ़ोटो आपके डिवाइस से बाहर नहीं जातीं।';

  @override
  String get noDuplicatesTitle => 'कोई डुप्लिकेट नहीं मिला';

  @override
  String get noDuplicatesBody =>
      'पिछले स्कैन में कोई डुप्लिकेट या लगातार खींची गई फ़ोटो नहीं मिली।';

  @override
  String get limitedAccessBanner =>
      'आपने केवल कुछ फ़ोटो की अनुमति दी है। आँकड़े और स्कैन परिणाम अधूरे हैं।';

  @override
  String get limitedAccessAllowAll => 'सभी की अनुमति दें';

  @override
  String get resultsTitle => 'स्कैन के नतीजे';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समूहों से खाली हो सकते हैं',
      one: '$count समूह से खाली हो सकते हैं',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count न पढ़े जा सकने वाले आइटम छोड़े गए',
      one: '$count न पढ़ा जा सकने वाला आइटम छोड़ा गया',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो देखी गईं',
      one: '$count फ़ोटो देखी गई',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'समूह फ़िल्टर करें';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterExact => '100% एक जैसी';

  @override
  String get filterBurst => 'लगातार खींची गई';

  @override
  String get filterSimilar => 'मिलती-जुलती';

  @override
  String groupTitleExact(String size) {
    return '100% एक जैसी · $size खाली होंगे';
  }

  @override
  String groupTitleBurst(String size) {
    return 'लगातार खींची गई · $size खाली होंगे';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'मिलती-जुलती · $size खाली होंगे';
  }

  @override
  String get groupSelectLabel => 'रखी जाने वाली फ़ोटो छोड़कर सभी चुनें';

  @override
  String get thumbKeep => 'रखें';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'फ़ोटो $position, रखी जाएगी, चुनी नहीं गई',
      'selected': 'फ़ोटो $position, चुनी गई',
      'other': 'फ़ोटो $position, चुनी नहीं गई',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और फ़ोटो दिखाएँ',
      one: '$count और फ़ोटो दिखाएँ',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'कोई डुप्लिकेट फ़ोटो नहीं मिली';

  @override
  String get resultsHomeButton => 'होम पर वापस जाएँ';

  @override
  String get adLabel => 'विज्ञापन';

  @override
  String get resultsErrorBody =>
      'स्कैन का नतीजा पढ़ा नहीं जा सका। कुछ भी नहीं हटाया गया।';

  @override
  String get resultsRescanButton => 'फिर से स्कैन करें';

  @override
  String get resultsFilterEmptyExact => 'एक जैसी फ़ोटो का कोई समूह नहीं बचा';

  @override
  String get resultsFilterEmptyBurst =>
      'लगातार खींची गई फ़ोटो का कोई समूह नहीं बचा';

  @override
  String get resultsFilterEmptyBody => 'बाकी समूह अभी भी हैं।';

  @override
  String get resultsShowAll => 'सभी दिखाएँ';

  @override
  String get resultsSimilarButton => 'लाइब्रेरी में मिलती-जुलती फ़ोटो खोजें';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम चुने गए',
      one: '$count आइटम चुना गया',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'लाइब्रेरी में मिलती-जुलती फ़ोटो खोजें · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'ट्रैश में $size तब तक जगह घेरे रहते हैं, जब तक आप उन्हें हमेशा के लिए नहीं हटाते।';
  }

  @override
  String get similarTitle => 'मिलती-जुलती फ़ोटो';

  @override
  String get whatIfTrashButton => 'ट्रैश में भेजें · 30 दिन में वापस लाएँ';

  @override
  String similarSummary(String groups) {
    return '$groups. अभी कुछ चुना नहीं गया है।';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'हमेशा के लिए हटाएँ · अभी $size खाली करें';
  }

  @override
  String get similarEmptyTitle => 'मिलती-जुलती फ़ोटो नहीं मिली';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम साफ़ करें',
      one: '$count आइटम साफ़ करें',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'नतीजों पर वापस जाएँ';

  @override
  String get whatIfBarLabel => 'चुने गए आइटम';

  @override
  String get whatIfClose => 'बंद करें';

  @override
  String get homeNoAccessTitle => 'फ़ोटो देखने की अनुमति नहीं है';

  @override
  String get homeNoAccessBody =>
      'डुप्लिकेट खोजने के लिए अनुमति दें। फ़ोटो आपके फ़ोन से बाहर नहीं जातीं।';

  @override
  String get homeNoAccessButton => 'अनुमति दें';

  @override
  String get audioNotGrantedNote =>
      'ऑडियो की अनुमति नहीं दी गई है, इसलिए यह हिस्सा “ऐप्स, सिस्टम और अन्य” में गिना जा रहा है।';

  @override
  String get viewProgressButton => 'प्रगति देखें';

  @override
  String otherSheetTitle(String size) {
    return 'ऐप्स, सिस्टम और अन्य · $size';
  }

  @override
  String get otherSheetIntro =>
      'उपयोग हो रही जगह में से फ़ोटो, वीडियो और ऑडियो घटाने के बाद बची हुई जगह। इसमें शामिल है:';

  @override
  String get otherSheetApps => 'ऐप्स और उनका डेटा';

  @override
  String get otherSheetSystem => 'ऑपरेटिंग सिस्टम';

  @override
  String get otherSheetFiles => 'दस्तावेज़ और अन्य फ़ाइलें';

  @override
  String get otherSheetNoListing =>
      'KeepSift इस हिस्से की सूची बनाने की अनुमति नहीं मांगता।';

  @override
  String get otherSheetLimitedWarning =>
      'इस हिस्से में अब भी वे फ़ोटो और ऑडियो शामिल हैं जिन्हें देखने की अनुमति ऐप को नहीं है।';

  @override
  String get otherSheetPhotosWarning =>
      'इस हिस्से में अब भी वे फ़ोटो और वीडियो शामिल हैं जिन्हें देखने की अनुमति ऐप को नहीं है।';

  @override
  String get otherSheetAudioWarning =>
      'इस हिस्से में अब भी वह ऑडियो शामिल है जिसे देखने की अनुमति ऐप को नहीं है।';

  @override
  String get otherSheetGotIt => 'समझ गया';

  @override
  String compareTitle(int position, int total) {
    return 'तुलना · $position / $total';
  }

  @override
  String get compareTitleSingle => 'फ़ोटो';

  @override
  String get comparePrevious => 'पिछली फ़ोटो';

  @override
  String get compareNext => 'अगली फ़ोटो';

  @override
  String get compareErrorTitle => 'फ़ोटो नहीं खुल सकी';

  @override
  String get compareErrorBody =>
      'हो सकता है कि फ़ाइल हटा दी गई हो या खराब हो गई हो।';

  @override
  String get compareBack => 'वापस';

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
      other: '$count फ़ोटो',
      one: '$count फ़ोटो',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'फ़ोटो समूह';

  @override
  String get groupKeepThis => 'यह फ़ोटो रखें';

  @override
  String groupSelectPhoto(int position) {
    return 'फ़ोटो $position चुनें';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'फ़ोटो $position देखें, रखी गई',
      'other': 'फ़ोटो $position देखें',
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
  String get groupEmptyTitle => 'यह समूह अब नहीं है';

  @override
  String get groupEmptyBody => 'फ़ोटो किसी और जगह से हटा दी गईं या बदल दी गईं।';

  @override
  String get groupEmptyButton => 'नतीजों पर वापस';

  @override
  String get groupErrorTitle => 'यह समूह पढ़ा नहीं जा सका';

  @override
  String get groupErrorBody => 'कुछ भी नहीं हटाया गया।';

  @override
  String get compareKeepLower => 'इसकी जगह नीचे वाली फ़ोटो रखें';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम ट्रैश में भेजे गए',
      one: '$count आइटम ट्रैश में भेजा गया',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'जब तक आप ट्रैश खाली नहीं करते या ज़्यादा से ज़्यादा 30 दिन नहीं बीतते, तब तक जगह खाली नहीं होगी।';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done आइटम भेजे गए, ',
      one: '$done आइटम भेजा गया, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left बाकी',
      one: '$left बाकी',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम नहीं भेजे जा सके और अपनी जगह पर ही हैं।',
      one: '$count आइटम नहीं भेजा जा सका और अपनी जगह पर ही है।',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'अभी खाली हुई जगह';

  @override
  String get cleanupHeldInTrash => 'ट्रैश में रखी जगह';

  @override
  String get cleanupEmptyTrashButton => 'ट्रैश खाली करें';

  @override
  String get cleanupUndoButton => 'पहले जैसा करें';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम फिर से आज़माएँ',
      one: '$count आइटम फिर से आज़माएँ',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'हो गया';

  @override
  String get cleanupTrashing => 'ट्रैश में भेजा जा रहा है';

  @override
  String get cleanupTrashFailed =>
      'ट्रैश में कुछ भी नहीं भेजा गया। फिर से कोशिश करें।';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम हमेशा के लिए हटाए गए',
      one: '$count आइटम हमेशा के लिए हटाया गया',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$total में से $free खाली।';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done आइटम हटाए गए, ',
      one: '$done आइटम हटाया गया, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left बाकी',
      one: '$left बाकी',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम नहीं हटाए जा सके और अपनी जगह पर ही हैं।',
      one: '$count आइटम नहीं हटाया जा सका और अपनी जगह पर ही है।',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'हटाया जा रहा है';

  @override
  String get cleanupDeleteFailed =>
      'हटाते समय कोई गड़बड़ी हुई। सूची अपडेट करने के लिए फिर से स्कैन करें।';

  @override
  String get cleanupRestoring => 'वापस लाया जा रहा है';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम वापस लाए गए',
      one: '$count आइटम वापस लाया गया',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done आइटम वापस लाए गए, ',
      one: '$done आइटम वापस लाया गया, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left अभी भी ट्रैश में',
      one: '$left अभी भी ट्रैश में',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'वापस नहीं लाया जा सका। आइटम अभी भी ट्रैश में हैं।';

  @override
  String get trashHeldNote =>
      'ट्रैश में रखा है, अब भी जगह ले रहा है। सिस्टम इसे ज़्यादा से ज़्यादा 30 दिन बाद हमेशा के लिए हटा देता है।';

  @override
  String get historyTitle => 'सफ़ाई का इतिहास';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '$days दिन बाकी',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'फ़ोटो';

  @override
  String get trashItemVideo => 'वीडियो';

  @override
  String get trashEmptyTitle => 'ट्रैश खाली है';

  @override
  String get trashEmptyBody =>
      'यहाँ भेजे गए आइटम 30 दिन तक वापस लाए जा सकते हैं।';

  @override
  String get trashErrorTitle => 'ट्रैश पढ़ा नहीं जा सका';

  @override
  String get trashErrorBody => 'कुछ भी नहीं बदला गया।';

  @override
  String get trashNoAccessTitle => 'फ़ोटो और वीडियो की अनुमति नहीं है';

  @override
  String get trashNoAccessBody =>
      'ट्रैश में क्या है और वह कितनी जगह ले रहा है, यह देखने के लिए अनुमति दें।';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'आकार के अनुसार, सबसे बड़े पहले।';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name चुनें';
  }

  @override
  String get categoryEmptyPhotosTitle => 'अभी कोई फ़ोटो नहीं है';

  @override
  String get categoryEmptyPhotosBody => 'इस फ़ोन की फ़ोटो यहाँ दिखेंगी।';

  @override
  String get categoryEmptyVideosTitle => 'अभी कोई वीडियो नहीं है';

  @override
  String get categoryEmptyVideosBody => 'इस फ़ोन के वीडियो यहाँ दिखेंगे।';

  @override
  String get categoryErrorTitle => 'सूची पढ़ी नहीं जा सकी';

  @override
  String get categoryErrorBody => 'थोड़ी देर में फिर कोशिश करें।';

  @override
  String get categoryMoreFailed => 'और लोड नहीं हो सके';

  @override
  String get categoryOpenFailed => 'कोई ऐप इस फ़ाइल को नहीं खोल सकता।';

  @override
  String get categoryNoAccessBody =>
      'फ़ोटो और वीडियो को आकार के अनुसार देखने के लिए एक्सेस की अनुमति दें।';

  @override
  String get categoryAudioNoAccessTitle => 'ऑडियो की अनुमति नहीं है';

  @override
  String get categoryAudioNoAccessBody =>
      'सिर्फ़ इस सूची के लिए। ऐप का बाकी हिस्सा पहले की तरह चलता है।';

  @override
  String get categoryEmptyAudioTitle => 'अभी कोई ऑडियो फ़ाइल नहीं है';

  @override
  String get categoryEmptyAudioBody => 'इस फ़ोन की ऑडियो फ़ाइलें यहाँ दिखेंगी।';

  @override
  String get categoryItemAudio => 'ऑडियो फ़ाइल';

  @override
  String get trashSelectAll => 'सभी चुनें';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम चुने गए',
      one: '$count आइटम चुना गया',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'चुने गए आइटम';

  @override
  String get trashRestoreButton => 'वापस लाएँ';

  @override
  String get trashActionsButton => 'हटाएँ या वापस लाएँ';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम हमेशा के लिए हटाए गए',
      one: '$count आइटम हमेशा के लिए हटाया गया',
    );
    return '$_temp0 · $size खाली हुआ';
  }

  @override
  String get trashDeleteFailed => 'हटाया नहीं जा सका। सूची दोबारा पढ़ी गई है।';

  @override
  String get historyFreedNote =>
      'हमेशा के लिए हटाने से खाली हुआ। ट्रैश में भेजना गिना नहीं जाता।';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size खाली हुआ';
  }

  @override
  String get historyEmptyTitle => 'अभी तक कोई सफ़ाई नहीं';

  @override
  String get historyEmptyBody => 'हर बार हटाना या वापस लाना यहाँ दर्ज होता है।';

  @override
  String get historyErrorTitle => 'इतिहास पढ़ा नहीं जा सका';

  @override
  String get historyErrorBody => 'आपकी फ़ोटो पर कोई असर नहीं पड़ा।';

  @override
  String get settingsPolicyOffline =>
      'नेटवर्क नहीं है, इसलिए गोपनीयता नीति अभी नहीं खुल सकती।';

  @override
  String get settingsAdChoices => 'विज्ञापन गोपनीयता विकल्प';

  @override
  String get settingsAdChoicesOffline =>
      'नेटवर्क नहीं है, इसलिए विज्ञापन गोपनीयता विकल्प अभी नहीं खुल सकते।';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get translationReportTitle => 'अनुवाद की गलती बताएं';

  @override
  String get translationReportSubject => 'KeepSift अनुवाद की गलती';

  @override
  String translationReportBody(String language, String version) {
    return 'स्क्रीन:\n\nगलत टेक्स्ट:\n\nबेहतर टेक्स्ट:\n\n---\nऐप की भाषा: $language\nऐप का वर्शन: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'एक बार खरीदें, सदस्यता नहीं।';

  @override
  String get proColFeature => 'सुविधा';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'शामिल';

  @override
  String get proFeatureAnalysis => 'स्टोरेज विश्लेषण, What-if, कारण';

  @override
  String get proFeatureDuplicates => 'डुप्लिकेट और लगातार खींची गई फ़ोटो';

  @override
  String get proFeatureSimilar => 'पूरी लाइब्रेरी की मिलती-जुलती फ़ोटो';

  @override
  String get proFeatureAds => 'विज्ञापन';

  @override
  String get proNotIncluded => 'शामिल नहीं';

  @override
  String get proAdsFree => 'हाँ';

  @override
  String get proAdsPro => 'नहीं';

  @override
  String proBuyButton(String price) {
    return 'एक बार खरीदें · $price';
  }

  @override
  String get proPriceLoading => 'कीमत ली जा रही है…';

  @override
  String get proPriceError => 'कीमत नहीं मिल सकी। नेटवर्क कनेक्शन जाँचें।';

  @override
  String get proPending =>
      'खरीदारी लंबित है। Google Play की पुष्टि होते ही Pro चालू होगा।';

  @override
  String get proNotFound => 'इस खाते पर कोई खरीदारी नहीं मिली।';

  @override
  String get proRestoreFailed =>
      'Google Play से संपर्क नहीं हो सका। फिर कोशिश करें।';

  @override
  String get proBuyFailed => 'खरीदारी पूरी नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get proSuccessTitle => 'KeepSift Pro चालू है';

  @override
  String get proSuccessBody => 'विज्ञापन बंद हैं।';

  @override
  String get proContinue => 'जारी रखें';

  @override
  String get proRestoreButton => 'खरीदारी बहाल करें';

  @override
  String get proClose => 'बंद करें';

  @override
  String get settingsProSubtitle => 'विज्ञापन नहीं, एक बार की खरीदारी';

  @override
  String get settingsProOwned => 'चालू हो गया। विज्ञापन नहीं।';

  @override
  String get settingsProPending => 'Google Play की पुष्टि का इंतज़ार';

  @override
  String get proRestoredSnack => 'Pro बहाल हो गया';

  @override
  String get settingsSensitivityTitle => 'मिलती-जुलती फ़ोटो की संवेदनशीलता';

  @override
  String get settingsSensitivityBody => 'सख़्त सेटिंग में गलतियाँ कम होती हैं।';

  @override
  String get settingsSensitivityLabel => 'संवेदनशीलता';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'फ़ोटो कंप्रेस करें';

  @override
  String get compressLevelLabel => 'कंप्रेशन स्तर';

  @override
  String get compressLevelSafe => 'सुरक्षित';

  @override
  String get compressLevelBalanced => 'संतुलित';

  @override
  String get compressLevelMax => 'अधिकतम';

  @override
  String get compressDescSafe =>
      'हर फ़ोटो का पूरा रेज़ोल्यूशन, तारीख़ और ब्योरा रखता है।';

  @override
  String get compressDescBalanced =>
      'आकार मध्यम रूप से घटाता है और हर फ़ोटो की तारीख़ और ब्योरा रखता है।';

  @override
  String get compressDescMax =>
      'सबसे छोटी फ़ाइलें बनाता है और हर फ़ोटो की तारीख़ और ब्योरा रखता है। बारीक ब्योरा हल्का पड़ सकता है।';

  @override
  String get compressFilterLabel => 'कंप्रेशन की स्थिति';

  @override
  String get compressFilterNot => 'कंप्रेस नहीं की गईं';

  @override
  String get compressFilterDone => 'कंप्रेस की गईं';

  @override
  String get compressDoneNote =>
      'इसमें कंप्रेस की गई मूल फ़ोटो और उनकी कॉपियाँ शामिल हैं। इन्हें दोबारा कंप्रेस नहीं किया जा सकता।';

  @override
  String get compressBadge => 'कंप्रेस की गई';

  @override
  String compressPhotoDone(int position) {
    return 'फ़ोटो $position, कंप्रेस की गई';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → लगभग $after';
  }

  @override
  String get compressKept => 'आपकी मूल फ़ोटो जैसी हैं वैसी ही रहती हैं।';

  @override
  String get compressPick => 'अनुमान देखने के लिए फ़ोटो चुनें।';

  @override
  String get compressEstimating =>
      'अनुमान के लिए कुछ फ़ोटो कंप्रेस की जा रही हैं…';

  @override
  String get compressEstimateFailed => 'बचत का अनुमान नहीं लगाया जा सका।';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो कंप्रेस करें',
      one: '$count फ़ोटो कंप्रेस करें',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'स्कैन चल रहा है। खत्म होने पर कंप्रेस कर सकेंगे।';

  @override
  String get compressNoLocation =>
      'कंप्रेस की गई कॉपियाँ फ़ोटो खींचने की जगह नहीं रखेंगी, क्योंकि फ़ोटो में लोकेशन पढ़ने की अनुमति नहीं है।';

  @override
  String get compressAllow => 'अनुमति दें';

  @override
  String get compressEmptyTitle => 'कंप्रेस करने के लिए कोई फ़ोटो नहीं';

  @override
  String get compressEmptyBody =>
      'आपकी फ़ोटो पहले से छोटी हैं, या एक्सेस की अनुमति नहीं है।';

  @override
  String get compressAllDoneTitle => 'कंप्रेस करने के लिए कोई फ़ोटो नहीं बची';

  @override
  String get compressAllDoneBody =>
      'कंप्रेस की गई फ़ोटो «कंप्रेस की गईं» में हैं।';

  @override
  String get compressViewDone => 'कंप्रेस की गई फ़ोटो देखें';

  @override
  String get compressErrorTitle => 'आपकी फ़ोटो पढ़ी नहीं जा सकीं';

  @override
  String get compressErrorBody => 'कोई फ़ाइल बनाई या हटाई नहीं गई।';

  @override
  String get compressBusy => 'स्कैन चल रहा है। खत्म होने पर फिर कोशिश करें।';

  @override
  String get compressStartFailed =>
      'कंप्रेस करना शुरू नहीं हो सका। फिर कोशिश करें।';

  @override
  String get compressRunTitle => 'कंप्रेस हो रहा है';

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
  String get compressPreparing => 'तैयारी हो रही है';

  @override
  String get compressProgressLabel => 'कंप्रेस होने की प्रगति';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कंप्रेस की गई कॉपियाँ बनीं',
      one: '$count कंप्रेस की गई कॉपी बनी',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Pictures/KeepSift में सेव की गईं।';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done फ़ोटो कंप्रेस हुईं, ',
      one: '$done फ़ोटो कंप्रेस हुई, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped छोड़ी गईं',
      one: '$skipped छोड़ी गई',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो पढ़ी नहीं जा सकीं।',
      one: '$count फ़ोटो पढ़ी नहीं जा सकी।',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count फ़ोटो पहले से काफ़ी छोटी हैं; कंप्रेस करने से और जगह नहीं बचेगी।',
      one:
          '$count फ़ोटो पहले से काफ़ी छोटी है; कंप्रेस करने से और जगह नहीं बचेगी।',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो के बाद रुक गया',
      one: '$count फ़ोटो के बाद रुक गया',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़ोटो के बाद जगह खत्म हो गई',
      one: '$count फ़ोटो के बाद जगह खत्म हो गई',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बनी हुई $count कॉपियाँ रखी गई हैं।',
      one: 'बनी हुई कॉपी रखी गई है।',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'मूल फ़ोटो ट्रैश में भेजें, फिर जगह बनाने के लिए उन्हें हमेशा के लिए हटाएँ।';

  @override
  String get compressResultNoAccess => 'फ़ोटो देखने की अनुमति हटा दी गई।';

  @override
  String get compressResultFailed => 'कंप्रेस करते समय कुछ गड़बड़ हो गई।';

  @override
  String get compressResultOriginals => 'मूल फ़ोटो, बिना बदलाव';

  @override
  String get compressResultCopies => 'नई कॉपियाँ';

  @override
  String compressResultExtra(String size) {
    return 'आपका फ़ोन अब $size ज़्यादा जगह इस्तेमाल कर रहा है। जगह तभी खाली होगी जब मूल फ़ोटो हमेशा के लिए हटाई जाएँगी।';
  }

  @override
  String get compressTrashOriginalsButton => 'मूल फ़ोटो ट्रैश में भेजें';

  @override
  String get compressKeepOriginalsButton => 'मूल फ़ोटो रखें';

  @override
  String get compressCopiesGone =>
      'कंप्रेस की गई कॉपियाँ नहीं मिलीं या बदल गईं, इसलिए मूल फ़ोटो रहेंगी।';

  @override
  String get compressNoSpaceTitle => 'कॉपियों के लिए जगह काफ़ी नहीं है';

  @override
  String get compressNoSpaceBody =>
      'आपकी मूल फ़ोटो जैसी थीं वैसी ही हैं। कुछ जगह खाली करें, फिर कोशिश करें।';

  @override
  String get compressFailedTitle => 'फ़ोटो कंप्रेस नहीं की जा सकीं';

  @override
  String get compressFailedBody =>
      'आपकी मूल फ़ोटो जैसी थीं वैसी ही हैं। कोई कॉपी नहीं बनी।';

  @override
  String get compressNoAccessBody =>
      'फ़ोटो देखने की अनुमति हटा दी गई। आपकी मूल फ़ोटो जैसी थीं वैसी ही हैं।';

  @override
  String get compressAllSmallTitle => 'फ़ोटो पहले से काफ़ी छोटी हैं';

  @override
  String get compressAllSmallBody =>
      'कंप्रेस करने से जगह नहीं बचती, इसलिए कोई कॉपी नहीं बनी। आपकी मूल फ़ोटो जैसी थीं वैसी ही हैं।';

  @override
  String get homeToolsTitle => 'टूल';

  @override
  String get proFeatureCompress => 'जगह बचाने के लिए फ़ोटो कंप्रेस करें';
}
