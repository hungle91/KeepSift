// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'فحص';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navTrash => 'المهملات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get reasonGroupExact => 'متطابقة بايتًا ببايت.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة متشابهة.',
      many: '$count صورة متشابهة.',
      few: '$count صور متشابهة.',
      two: 'صورتان متشابهتان.',
      one: 'صورة واحدة متشابهة.',
      zero: '$count صورة متشابهة.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'الصورة المحتفَظ بها من المفضّلة.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'الصورة المحتفَظ بها هي الأصل في $bucket.';
  }

  @override
  String get reasonKeepHighestResolution => 'الصورة المحتفَظ بها بأعلى دقة.';

  @override
  String reasonKeepSharpest(String size) {
    return 'الصورة المحتفَظ بها هي الأوضح، $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'الصورة المحتفَظ بها هي الأكبر، $size.';
  }

  @override
  String get reasonKeepEarliest => 'الصورة المحتفَظ بها هي أقدم نسخة.';

  @override
  String sizeBytes(String value) {
    return '$value ب';
  }

  @override
  String sizeKilobytes(String value) {
    return '$value ك.ب';
  }

  @override
  String sizeMegabytes(String value) {
    return '$value م.ب';
  }

  @override
  String sizeGigabytes(String value) {
    return '$value غ.ب';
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
      other: '$count صورة التُقطت خلال ',
      many: '$count صورة التُقطت خلال ',
      few: '$count صور التُقطت خلال ',
      two: 'صورتان التُقطتا خلال ',
      one: 'صورة واحدة التُقطت خلال ',
      zero: '$count صورة التُقطت خلال ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: '$seconds ثانية',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة التُقطت خلال ',
      many: '$count صورة التُقطت خلال ',
      few: '$count صور التُقطت خلال ',
      two: 'صورتان التُقطتا خلال ',
      one: 'صورة واحدة التُقطت خلال ',
      zero: '$count صورة التُقطت خلال ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتين',
      one: 'دقيقة واحدة',
      zero: '$minutes دقيقة',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة التُقطت خلال ',
      many: '$count صورة التُقطت خلال ',
      few: '$count صور التُقطت خلال ',
      two: 'صورتان التُقطتا خلال ',
      one: 'صورة واحدة التُقطت خلال ',
      zero: '$count صورة التُقطت خلال ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ساعة',
      many: '$hours ساعة',
      few: '$hours ساعات',
      two: 'ساعتين',
      one: 'ساعة واحدة',
      zero: '$hours ساعة',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return 'متاح $size';
  }

  @override
  String storageUsed(String used, String total) {
    return 'المستخدم $used من $total';
  }

  @override
  String get categoryImages => 'الصور';

  @override
  String get categoryVideos => 'الفيديو';

  @override
  String get categoryAudio => 'الصوت';

  @override
  String get categoryOther => 'التطبيقات والنظام وأخرى';

  @override
  String get categoryNoPermission => 'لم يتم منح الإذن';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'الصور $images، الفيديو $videos، الصوت $audio، أخرى $other، متاح $free';
  }

  @override
  String get rulerAudioNotMeasured => 'غير مقاس';

  @override
  String get storageErrorBanner =>
      'تعذّرت قراءة مساحة التخزين. يتم عرض الأرقام السابقة.';

  @override
  String get storageErrorTitle => 'تعذّرت قراءة التخزين';

  @override
  String get storageErrorBody =>
      'حدث خطأ أثناء قراءة مساحة تخزين الهاتف. حاول مرة أخرى.';

  @override
  String get retryButton => 'إعادة المحاولة';

  @override
  String get loadingLabel => 'جارٍ التحميل';

  @override
  String get scanTitle => 'جارٍ الفحص';

  @override
  String get scanPreparing => 'جارٍ التحضير';

  @override
  String get scanStageIndexing => 'فهرسة المكتبة';

  @override
  String get scanStageQuickHash => 'مقارنة المحتوى';

  @override
  String get scanStageFullHash => 'تأكيد الصور المتطابقة';

  @override
  String get scanStageBurst => 'البحث عن اللقطات المتتابعة';

  @override
  String get scanStageAnalyze => 'تحليل كل صورة';

  @override
  String get scanStageCompare => 'مقارنة المكتبة بالكامل';

  @override
  String get scanBackgroundNotify =>
      'يمكنك مغادرة هذه الشاشة. يستمر الفحص ويظهر في الإشعارات.';

  @override
  String get scanBackground => 'يمكنك مغادرة هذه الشاشة. يستمر الفحص في العمل.';

  @override
  String get scanNotifyButton => 'عرض التقدّم في الإشعارات';

  @override
  String get scanCancelButton => 'إلغاء';

  @override
  String get scanNotificationTitle => 'جارٍ فحص الصور';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'تقدّم الفحص';

  @override
  String get compressNotificationTitle => 'جارٍ ضغط الصور';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'تقدّم الضغط';

  @override
  String get compressCancelButton => 'إلغاء';

  @override
  String get scanErrorTitle => 'توقف الفحص';

  @override
  String get scanNoAccessBody =>
      'تمت إزالة إذن الوصول إلى الصور. لم يُحذف أي شيء.';

  @override
  String get scanFailedBody => 'حدث خطأ أثناء الفحص. لم يُحذف أي شيء.';

  @override
  String get scanGrantAccessButton => 'منح الإذن مرة أخرى';

  @override
  String get scanProgressLabel => 'تقدّم الفحص';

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
  String get onboardingTitle => 'اعرف سبب امتلاء هاتفك';

  @override
  String get onboardingPermissionTitle =>
      'يحتاج إلى الوصول إلى الصور والفيديوهات';

  @override
  String get onboardingPermissionBody =>
      'لقياس المساحة والعثور على النسخ المكررة.';

  @override
  String get onboardingPrivacyTitle => 'صورك لا تغادر هاتفك';

  @override
  String get onboardingPrivacyBody => 'يتم كل التحليل على الهاتف.';

  @override
  String get onboardingControlTitle => 'أنت تقرر ما يُحذف';

  @override
  String get onboardingControlBody => 'لا يُحذف شيء قبل أن تؤكد.';

  @override
  String get onboardingAnalyticsTitle => 'إرسال بيانات مجهولة الهوية';

  @override
  String get onboardingAnalyticsBody =>
      'عدد مرات الاستخدام والأخطاء، دون أسماء ملفات أو صور.';

  @override
  String get onboardingPolicyLink => 'سياسة الخصوصية';

  @override
  String get onboardingLater => 'لاحقًا';

  @override
  String get onboardingAllow => 'السماح بالوصول إلى الصور والفيديوهات';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة صور مكررة · $size',
      many: '$count مجموعة صور مكررة · $size',
      few: '$count مجموعات صور مكررة · $size',
      two: 'مجموعتا صور مكررة · $size',
      one: 'مجموعة صور مكررة واحدة · $size',
      zero: '$count مجموعة صور مكررة · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'نتيجة آخر عملية فحص';

  @override
  String suggestionTrashTitle(String size) {
    return 'المهملات تحتفظ بـ $size';
  }

  @override
  String get suggestionTrashBody => 'ما زالت تشغل مساحة حتى تحذفها نهائيًا';

  @override
  String get neverScannedTitle => 'لم يتم الفحص بعد';

  @override
  String get neverScannedBody =>
      'افحص للعثور على الصور المكررة والصور المتتابعة. لا تغادر الصور جهازك.';

  @override
  String get noDuplicatesTitle => 'لم يتم العثور على صور مكررة';

  @override
  String get noDuplicatesBody => 'لم يجد آخر فحص صورًا مكررة أو متتابعة.';

  @override
  String get limitedAccessBanner =>
      'سمحت بالوصول إلى بعض الصور فقط. الأرقام ونتائج الفحص غير مكتملة.';

  @override
  String get limitedAccessAllowAll => 'السماح بالكل';

  @override
  String get resultsTitle => 'نتائج الفحص';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمكن تحريرها من $count مجموعة',
      many: 'يمكن تحريرها من $count مجموعة',
      few: 'يمكن تحريرها من $count مجموعات',
      two: 'يمكن تحريرها من مجموعتين',
      one: 'يمكن تحريرها من مجموعة واحدة',
      zero: 'يمكن تحريرها من $count مجموعة',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تخطي $count عنصر غير قابل للقراءة',
      many: 'تم تخطي $count عنصرًا غير قابل للقراءة',
      few: 'تم تخطي $count عناصر غير قابلة للقراءة',
      two: 'تم تخطي عنصرين غير قابلين للقراءة',
      one: 'تم تخطي عنصر واحد غير قابل للقراءة',
      zero: 'تم تخطي $count عنصر غير قابل للقراءة',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم فحص $count صورة',
      many: 'تم فحص $count صورة',
      few: 'تم فحص $count صور',
      two: 'تم فحص صورتين',
      one: 'تم فحص صورة واحدة',
      zero: 'تم فحص $count صورة',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'تصفية المجموعات';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterExact => 'متطابقة 100%';

  @override
  String get filterBurst => 'لقطات متتابعة';

  @override
  String get filterSimilar => 'متشابهة';

  @override
  String groupTitleExact(String size) {
    return 'متطابقة 100% · تحرر $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'لقطات متتابعة · تحرر $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'متشابهة · تحرر $size';
  }

  @override
  String get groupSelectLabel => 'تحديد كل الصور باستثناء المحتفَظ بها';

  @override
  String get thumbKeep => 'احتفاظ';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'الصورة $position، محتفَظ بها، غير محددة',
      'selected': 'الصورة $position، محددة',
      'other': 'الصورة $position، غير محددة',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count صورة أخرى',
      many: 'عرض $count صورة أخرى',
      few: 'عرض $count صور أخرى',
      two: 'عرض صورتين أخريين',
      one: 'عرض صورة أخرى',
      zero: 'عرض $count صورة أخرى',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'لم يتم العثور على صور مكررة';

  @override
  String get resultsHomeButton => 'العودة إلى الرئيسية';

  @override
  String get adLabel => 'إعلان';

  @override
  String get resultsErrorBody => 'تعذّرت قراءة نتيجة الفحص. لم يتم حذف أي شيء.';

  @override
  String get resultsRescanButton => 'فحص مرة أخرى';

  @override
  String get resultsFilterEmptyExact => 'لم تبقَ مجموعات متطابقة';

  @override
  String get resultsFilterEmptyBurst => 'لم تبقَ مجموعات لقطات متتابعة';

  @override
  String get resultsFilterEmptyBody => 'المجموعات الأخرى ما زالت موجودة.';

  @override
  String get resultsShowAll => 'عرض الكل';

  @override
  String get resultsSimilarButton => 'ابحث عن الصور المتشابهة في المكتبة';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر محدد',
      many: '$count عنصرًا محددًا',
      few: '$count عناصر محددة',
      two: 'عنصران محددان',
      one: 'عنصر واحد محدد',
      zero: '$count عنصر محدد',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'ابحث عن الصور المتشابهة في المكتبة · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'في المهملات، تظل $size تشغل مساحة إلى أن تحذفها نهائيًا.';
  }

  @override
  String get similarTitle => 'صور متشابهة';

  @override
  String get whatIfTrashButton => 'نقل إلى المهملات · تراجع خلال 30 يومًا';

  @override
  String similarSummary(String groups) {
    return '$groups. لم يتم تحديد أي شيء بعد.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'حذف نهائي · تحرير $size الآن';
  }

  @override
  String get similarEmptyTitle => 'لم يتم العثور على صور متشابهة';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنظيف $count عنصر',
      many: 'تنظيف $count عنصرًا',
      few: 'تنظيف $count عناصر',
      two: 'تنظيف عنصرين',
      one: 'تنظيف عنصر واحد',
      zero: 'تنظيف $count عنصر',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'العودة إلى النتائج';

  @override
  String get whatIfBarLabel => 'العناصر المحددة';

  @override
  String get whatIfClose => 'إغلاق';

  @override
  String get homeNoAccessTitle => 'لا يوجد إذن لعرض الصور';

  @override
  String get homeNoAccessBody =>
      'اسمح بالوصول للعثور على الصور المكررة. لا تغادر الصور هاتفك.';

  @override
  String get homeNoAccessButton => 'منح الإذن';

  @override
  String get audioNotGrantedNote =>
      'لم يتم منح إذن الصوت، لذا يُحتسب هذا الجزء ضمن «التطبيقات والنظام وأخرى».';

  @override
  String get viewProgressButton => 'عرض التقدم';

  @override
  String otherSheetTitle(String size) {
    return 'التطبيقات والنظام وأخرى · $size';
  }

  @override
  String get otherSheetIntro =>
      'هذا ما تبقّى من المساحة المستخدمة بعد طرح الصور والفيديوهات والصوت. يشمل:';

  @override
  String get otherSheetApps => 'التطبيقات وبياناتها';

  @override
  String get otherSheetSystem => 'نظام التشغيل';

  @override
  String get otherSheetFiles => 'المستندات والملفات الأخرى';

  @override
  String get otherSheetNoListing => 'لا يطلب KeepSift إذنًا لعرض هذا الجزء.';

  @override
  String get otherSheetLimitedWarning =>
      'ما زال هذا الجزء يتضمن صورًا وصوتًا لا يُسمح للتطبيق بالوصول إليها.';

  @override
  String get otherSheetPhotosWarning =>
      'ما زال هذا الجزء يتضمن صورًا وفيديوهات لا يُسمح للتطبيق بالوصول إليها.';

  @override
  String get otherSheetAudioWarning =>
      'ما زال هذا الجزء يتضمن صوتًا لا يُسمح للتطبيق بالوصول إليه.';

  @override
  String get otherSheetGotIt => 'فهمت';

  @override
  String compareTitle(int position, int total) {
    return 'مقارنة · $position / $total';
  }

  @override
  String get compareTitleSingle => 'صورة';

  @override
  String get comparePrevious => 'الصورة السابقة';

  @override
  String get compareNext => 'الصورة التالية';

  @override
  String get compareErrorTitle => 'تعذّر فتح الصورة';

  @override
  String get compareErrorBody => 'ربما حُذف الملف أو تلف.';

  @override
  String get compareBack => 'رجوع';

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
      other: '$count صورة',
      many: '$count صورة',
      few: '$count صور',
      two: 'صورتان',
      one: 'صورة واحدة',
      zero: '$count صورة',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'مجموعة صور';

  @override
  String get groupKeepThis => 'احتفظ بهذه الصورة';

  @override
  String groupSelectPhoto(int position) {
    return 'تحديد الصورة $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'عرض الصورة $position، محتفَظ بها',
      'other': 'عرض الصورة $position',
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
  String get groupEmptyTitle => 'لم تعد هذه المجموعة موجودة';

  @override
  String get groupEmptyBody => 'حُذفت الصور أو تغيّرت في مكان آخر.';

  @override
  String get groupEmptyButton => 'العودة إلى النتائج';

  @override
  String get groupErrorTitle => 'تعذّرت قراءة هذه المجموعة';

  @override
  String get groupErrorBody => 'لم يُحذف شيء.';

  @override
  String get compareKeepLower => 'احتفظ بالصورة السفلية بدلاً منها';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم نقل $count عنصر إلى المهملات',
      many: 'تم نقل $count عنصرًا إلى المهملات',
      few: 'تم نقل $count عناصر إلى المهملات',
      two: 'تم نقل عنصرين إلى المهملات',
      one: 'تم نقل عنصر واحد إلى المهملات',
      zero: 'تم نقل $count عنصر إلى المهملات',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'لن تتوفر مساحة إضافية حتى تُفرغ المهملات أو تمر 30 يومًا على الأكثر.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'تم نقل $done عنصر، ',
      many: 'تم نقل $done عنصرًا، ',
      few: 'تم نقل $done عناصر، ',
      two: 'تم نقل عنصرين، ',
      one: 'تم نقل عنصر واحد، ',
      zero: 'تم نقل $done عنصر، ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'وبقي $left عنصر',
      many: 'وبقي $left عنصرًا',
      few: 'وبقيت $left عناصر',
      two: 'وبقي عنصران',
      one: 'وبقي عنصر واحد',
      zero: 'وبقي $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر نقل $count عنصر وما زالت في مكانها.',
      many: 'تعذّر نقل $count عنصرًا وما زالت في مكانها.',
      few: 'تعذّر نقل $count عناصر وما زالت في مكانها.',
      two: 'تعذّر نقل عنصرين وما زالا في مكانهما.',
      one: 'تعذّر نقل عنصر واحد وما زال في مكانه.',
      zero: 'تعذّر نقل $count عنصر وما زال في مكانه.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'تم تحريرها الآن';

  @override
  String get cleanupHeldInTrash => 'محفوظة في المهملات';

  @override
  String get cleanupEmptyTrashButton => 'إفراغ المهملات';

  @override
  String get cleanupUndoButton => 'تراجع';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إعادة محاولة $count عنصر',
      many: 'إعادة محاولة $count عنصرًا',
      few: 'إعادة محاولة $count عناصر',
      two: 'إعادة محاولة عنصرين',
      one: 'إعادة محاولة عنصر واحد',
      zero: 'إعادة محاولة $count عنصر',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'تم';

  @override
  String get cleanupTrashing => 'جارٍ النقل إلى المهملات';

  @override
  String get cleanupTrashFailed =>
      'لم يتم نقل أي شيء إلى المهملات. أعد المحاولة.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count عنصر نهائيًا',
      many: 'تم حذف $count عنصرًا نهائيًا',
      few: 'تم حذف $count عناصر نهائيًا',
      two: 'تم حذف عنصرين نهائيًا',
      one: 'تم حذف عنصر واحد نهائيًا',
      zero: 'تم حذف $count عنصر نهائيًا',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return 'المساحة الفارغة $free من $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'تم حذف $done عنصر، ',
      many: 'تم حذف $done عنصرًا، ',
      few: 'تم حذف $done عناصر، ',
      two: 'تم حذف عنصرين، ',
      one: 'تم حذف عنصر واحد، ',
      zero: 'تم حذف $done عنصر، ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'وبقي $left عنصر',
      many: 'وبقي $left عنصرًا',
      few: 'وبقيت $left عناصر',
      two: 'وبقي عنصران',
      one: 'وبقي عنصر واحد',
      zero: 'وبقي $left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر حذف $count عنصر وما زالت في مكانها.',
      many: 'تعذّر حذف $count عنصرًا وما زالت في مكانها.',
      few: 'تعذّر حذف $count عناصر وما زالت في مكانها.',
      two: 'تعذّر حذف عنصرين وما زالا في مكانهما.',
      one: 'تعذّر حذف عنصر واحد وما زال في مكانه.',
      zero: 'تعذّر حذف $count عنصر وما زال في مكانه.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'جارٍ الحذف';

  @override
  String get cleanupDeleteFailed =>
      'حدث خطأ أثناء الحذف. افحص مرة أخرى لتحديث القائمة.';

  @override
  String get cleanupRestoring => 'جارٍ الاستعادة';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت استعادة $count عنصر',
      many: 'تمت استعادة $count عنصرًا',
      few: 'تمت استعادة $count عناصر',
      two: 'تمت استعادة عنصرين',
      one: 'تمت استعادة عنصر واحد',
      zero: 'تمت استعادة $count عنصر',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'تمت استعادة $done عنصر، ',
      many: 'تمت استعادة $done عنصرًا، ',
      few: 'تمت استعادة $done عناصر، ',
      two: 'تمت استعادة عنصرين، ',
      one: 'تمت استعادة عنصر واحد، ',
      zero: 'تمت استعادة $done عنصر، ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'وبقي $left عنصر في المهملات',
      many: 'وبقي $left عنصرًا في المهملات',
      few: 'وبقيت $left عناصر في المهملات',
      two: 'وبقي عنصران في المهملات',
      one: 'وبقي عنصر واحد في المهملات',
      zero: 'وبقي $left في المهملات',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'تعذّرت الاستعادة. لا تزال العناصر في المهملات.';

  @override
  String get trashHeldNote =>
      'محفوظة في المهملات وما زالت تشغل مساحة. يحذفها النظام نهائيًا بعد 30 يومًا على الأكثر.';

  @override
  String get historyTitle => 'سجل التنظيف';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متبقٍ $days يوم',
      many: 'متبقٍ $days يومًا',
      few: 'متبقٍ $days أيام',
      two: 'متبقٍ يومان',
      one: 'متبقٍ يوم واحد',
      zero: 'متبقٍ $days يوم',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'صورة';

  @override
  String get trashItemVideo => 'فيديو';

  @override
  String get trashEmptyTitle => 'المهملات فارغة';

  @override
  String get trashEmptyBody =>
      'يمكن استعادة العناصر التي تنقلها إلى هنا خلال 30 يومًا.';

  @override
  String get trashErrorTitle => 'تعذّرت قراءة المهملات';

  @override
  String get trashErrorBody => 'لم يتغيّر شيء.';

  @override
  String get trashNoAccessTitle => 'الوصول إلى الصور والفيديو غير مسموح';

  @override
  String get trashNoAccessBody =>
      'اسمح بالوصول لرؤية ما في المهملات والمساحة التي تشغلها.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'مرتبة حسب الحجم، الأكبر أولاً.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'تحديد $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'لا توجد صور بعد';

  @override
  String get categoryEmptyPhotosBody =>
      'ستظهر هنا الصور الموجودة على هذا الهاتف.';

  @override
  String get categoryEmptyVideosTitle => 'لا توجد مقاطع فيديو بعد';

  @override
  String get categoryEmptyVideosBody =>
      'ستظهر هنا مقاطع الفيديو الموجودة على هذا الهاتف.';

  @override
  String get categoryErrorTitle => 'تعذّرت قراءة القائمة';

  @override
  String get categoryErrorBody => 'حاول مرة أخرى بعد قليل.';

  @override
  String get categoryMoreFailed => 'تعذّر تحميل المزيد';

  @override
  String get categoryOpenFailed => 'لا يوجد تطبيق يمكنه فتح هذا الملف.';

  @override
  String get categoryNoAccessBody =>
      'اسمح بالوصول لعرض الصور ومقاطع الفيديو حسب الحجم.';

  @override
  String get categoryAudioNoAccessTitle => 'الوصول إلى الصوت غير مسموح';

  @override
  String get categoryAudioNoAccessBody =>
      'يُستخدم لهذه القائمة فقط. باقي التطبيق يعمل كالمعتاد.';

  @override
  String get categoryEmptyAudioTitle => 'لا توجد ملفات صوتية بعد';

  @override
  String get categoryEmptyAudioBody =>
      'ستظهر هنا الملفات الصوتية الموجودة على هذا الهاتف.';

  @override
  String get categoryItemAudio => 'ملف صوتي';

  @override
  String get trashSelectAll => 'تحديد الكل';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر محدد',
      many: '$count عنصرًا محددًا',
      few: '$count عناصر محددة',
      two: 'عنصران محددان',
      one: 'عنصر واحد محدد',
      zero: '$count عنصر محدد',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'العناصر المحددة';

  @override
  String get trashRestoreButton => 'استعادة';

  @override
  String get trashActionsButton => 'حذف أو استعادة';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حذف $count عنصر نهائيًا',
      many: 'تم حذف $count عنصرًا نهائيًا',
      few: 'تم حذف $count عناصر نهائيًا',
      two: 'تم حذف عنصرين نهائيًا',
      one: 'تم حذف عنصر واحد نهائيًا',
      zero: 'تم حذف $count عنصر نهائيًا',
    );
    return '$_temp0 · تم تحرير $size';
  }

  @override
  String get trashDeleteFailed => 'تعذّر الحذف. تمت قراءة القائمة من جديد.';

  @override
  String get historyFreedNote =>
      'تم تحريرها بالحذف النهائي. النقل إلى المهملات غير محتسب.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · تم تحرير $size';
  }

  @override
  String get historyEmptyTitle => 'لا توجد عمليات تنظيف بعد';

  @override
  String get historyEmptyBody => 'تُسجَّل هنا كل عملية حذف أو استعادة.';

  @override
  String get historyErrorTitle => 'تعذّرت قراءة السجل';

  @override
  String get historyErrorBody => 'صورك لم تتأثر.';

  @override
  String get settingsPolicyOffline =>
      'لا يوجد اتصال بالشبكة، لذا تعذّر فتح سياسة الخصوصية.';

  @override
  String get settingsAdChoices => 'خيارات خصوصية الإعلانات';

  @override
  String get settingsAdChoicesOffline =>
      'لا يوجد اتصال بالشبكة، لذا تعذّر فتح خيارات خصوصية الإعلانات.';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get translationReportTitle => 'الإبلاغ عن خطأ في الترجمة';

  @override
  String get translationReportSubject => 'خطأ في ترجمة KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'الشاشة:\n\nالنص الخاطئ:\n\nالنص الأفضل:\n\n---\nلغة التطبيق: $language\nإصدار التطبيق: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'عملية شراء واحدة، بلا اشتراك.';

  @override
  String get proColFeature => 'الميزة';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'مشمول';

  @override
  String get proFeatureAnalysis => 'تحليل المساحة، What-if، الأسباب';

  @override
  String get proFeatureDuplicates => 'الصور المكررة والمتتابعة';

  @override
  String get proFeatureSimilar => 'الصور المتشابهة في المكتبة بالكامل';

  @override
  String get proFeatureAds => 'الإعلانات';

  @override
  String get proNotIncluded => 'غير متضمّن';

  @override
  String get proAdsFree => 'نعم';

  @override
  String get proAdsPro => 'لا';

  @override
  String proBuyButton(String price) {
    return 'اشترِ مرة واحدة · $price';
  }

  @override
  String get proPriceLoading => 'جارٍ جلب السعر…';

  @override
  String get proPriceError => 'تعذّر جلب السعر. تحقق من اتصال الشبكة.';

  @override
  String get proPending =>
      'عملية الشراء قيد الانتظار. يُفعَّل Pro عندما يؤكدها Google Play.';

  @override
  String get proNotFound => 'لم يتم العثور على عملية شراء في هذا الحساب.';

  @override
  String get proRestoreFailed => 'تعذّر الاتصال بـ Google Play. حاول مرة أخرى.';

  @override
  String get proBuyFailed => 'تعذّر إتمام الشراء. حاول مرة أخرى.';

  @override
  String get proSuccessTitle => 'تم تفعيل KeepSift Pro';

  @override
  String get proSuccessBody => 'الإعلانات متوقفة.';

  @override
  String get proContinue => 'متابعة';

  @override
  String get proRestoreButton => 'استعادة عملية الشراء';

  @override
  String get proClose => 'إغلاق';

  @override
  String get settingsProSubtitle => 'بلا إعلانات، شراء لمرة واحدة';

  @override
  String get settingsProOwned => 'تم التفعيل. بلا إعلانات.';

  @override
  String get settingsProPending => 'بانتظار تأكيد Google Play';

  @override
  String get proRestoredSnack => 'تمت استعادة Pro';

  @override
  String get settingsSensitivityTitle => 'حساسية الصور المتشابهة';

  @override
  String get settingsSensitivityBody => 'كلما زادت الصرامة قلّت الأخطاء.';

  @override
  String get settingsSensitivityLabel => 'الحساسية';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'ضغط الصور';

  @override
  String get compressLevelLabel => 'مستوى الضغط';

  @override
  String get compressLevelSafe => 'آمن';

  @override
  String get compressLevelBalanced => 'متوازن';

  @override
  String get compressLevelMax => 'أقصى';

  @override
  String get compressDescSafe =>
      'يحافظ على الدقة الكاملة وتاريخ كل صورة وتفاصيلها.';

  @override
  String get compressDescBalanced =>
      'يقلل الحجم باعتدال ويحافظ على تاريخ كل صورة وتفاصيلها.';

  @override
  String get compressDescMax =>
      'ينتج أصغر الملفات ويحافظ على تاريخ كل صورة وتفاصيلها. قد تضعف التفاصيل الدقيقة.';

  @override
  String get compressFilterLabel => 'حالة الضغط';

  @override
  String get compressFilterNot => 'غير مضغوطة';

  @override
  String get compressFilterDone => 'مضغوطة';

  @override
  String get compressDoneNote =>
      'تشمل الأصول المضغوطة ونسخها. لا يمكن ضغطها مرة أخرى.';

  @override
  String get compressBadge => 'مضغوطة';

  @override
  String compressPhotoDone(int position) {
    return 'الصورة $position، مضغوطة';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before ← حوالي $after';
  }

  @override
  String get compressKept => 'تبقى صورك الأصلية كما هي.';

  @override
  String get compressPick => 'حدد صورًا لعرض التقدير.';

  @override
  String get compressEstimating => 'جارٍ ضغط بضع صور للتقدير…';

  @override
  String get compressEstimateFailed => 'تعذّر تقدير المساحة الموفَّرة.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ضغط $count صورة',
      many: 'ضغط $count صورة',
      few: 'ضغط $count صور',
      two: 'ضغط صورتين',
      one: 'ضغط صورة واحدة',
      zero: 'ضغط $count صورة',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'هناك فحص قيد التنفيذ. يمكنك الضغط عند انتهائه.';

  @override
  String get compressNoLocation =>
      'لن تحتفظ النسخ المضغوطة بمكان التقاط الصورة لأن قراءة الموقع في الصور غير مسموح بها.';

  @override
  String get compressAllow => 'السماح';

  @override
  String get compressEmptyTitle => 'لا توجد صور للضغط';

  @override
  String get compressEmptyBody => 'صورك صغيرة بالفعل أو الوصول غير مسموح به.';

  @override
  String get compressAllDoneTitle => 'لا توجد صور متبقية للضغط';

  @override
  String get compressAllDoneBody => 'الصور المضغوطة موجودة ضمن «مضغوطة».';

  @override
  String get compressViewDone => 'عرض الصور المضغوطة';

  @override
  String get compressErrorTitle => 'تعذّرت قراءة صورك';

  @override
  String get compressErrorBody => 'لم يتم إنشاء أي ملف ولا حذفه.';

  @override
  String get compressBusy => 'هناك فحص قيد التنفيذ. حاول مرة أخرى عند انتهائه.';

  @override
  String get compressStartFailed => 'تعذّر بدء الضغط. حاول مرة أخرى.';

  @override
  String get compressRunTitle => 'جارٍ الضغط';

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
  String get compressPreparing => 'جارٍ التحضير';

  @override
  String get compressProgressLabel => 'تقدّم الضغط';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إنشاء $count نسخة مضغوطة',
      many: 'تم إنشاء $count نسخة مضغوطة',
      few: 'تم إنشاء $count نسخ مضغوطة',
      two: 'تم إنشاء نسختين مضغوطتين',
      one: 'تم إنشاء نسخة مضغوطة واحدة',
      zero: 'تم إنشاء $count نسخة مضغوطة',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'تم الحفظ في Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'تم ضغط $done صورة، ',
      many: 'تم ضغط $done صورة، ',
      few: 'تم ضغط $done صور، ',
      two: 'تم ضغط صورتين، ',
      one: 'تم ضغط صورة واحدة، ',
      zero: 'تم ضغط $done صورة، ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: 'وتم تخطي $skipped صورة',
      many: 'وتم تخطي $skipped صورة',
      few: 'وتم تخطي $skipped صور',
      two: 'وتم تخطي صورتين',
      one: 'وتم تخطي صورة واحدة',
      zero: 'وتم تخطي $skipped صورة',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّرت قراءة $count صورة.',
      many: 'تعذّرت قراءة $count صورة.',
      few: 'تعذّرت قراءة $count صور.',
      two: 'تعذّرت قراءة صورتين.',
      one: 'تعذّرت قراءة صورة واحدة.',
      zero: 'تعذّرت قراءة $count صورة.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة صغيرة بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
      many: '$count صورة صغيرة بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
      few: '$count صور صغيرة بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
      two: 'صورتان صغيرتان بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
      one: 'صورة واحدة صغيرة بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
      zero: '$count صورة صغيرة بما يكفي بالفعل، ولن يوفّر الضغط مساحة أكبر.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'توقف بعد $count صورة',
      many: 'توقف بعد $count صورة',
      few: 'توقف بعد $count صور',
      two: 'توقف بعد صورتين',
      one: 'توقف بعد صورة واحدة',
      zero: 'توقف بعد $count صورة',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'نفدت المساحة بعد $count صورة',
      many: 'نفدت المساحة بعد $count صورة',
      few: 'نفدت المساحة بعد $count صور',
      two: 'نفدت المساحة بعد صورتين',
      one: 'نفدت المساحة بعد صورة واحدة',
      zero: 'نفدت المساحة بعد $count صورة',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم الاحتفاظ بـ $count نسخة أُنشئت.',
      many: 'تم الاحتفاظ بـ $count نسخة أُنشئت.',
      few: 'تم الاحتفاظ بـ $count نسخ أُنشئت.',
      two: 'تم الاحتفاظ بالنسختين اللتين أُنشئتا.',
      one: 'تم الاحتفاظ بالنسخة التي أُنشئت.',
      zero: 'تم الاحتفاظ بـ $count نسخة أُنشئت.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'انقل الصور الأصلية إلى المهملات، ثم احذفها نهائيًا لتوفير مساحة.';

  @override
  String get compressResultNoAccess => 'تمت إزالة إذن الوصول إلى الصور.';

  @override
  String get compressResultFailed => 'حدث خطأ أثناء الضغط.';

  @override
  String get compressResultOriginals => 'الصور الأصلية، دون تغيير';

  @override
  String get compressResultCopies => 'نسخ جديدة';

  @override
  String compressResultExtra(String size) {
    return 'يستخدم هاتفك الآن $size إضافية. لا تقل المساحة المستخدمة إلا بعد حذف الصور الأصلية نهائيًا.';
  }

  @override
  String get compressTrashOriginalsButton => 'نقل الصور الأصلية إلى المهملات';

  @override
  String get compressKeepOriginalsButton => 'الاحتفاظ بالصور الأصلية';

  @override
  String get compressCopiesGone =>
      'النسخ المضغوطة مفقودة أو تغيّرت، لذا تبقى الصور الأصلية.';

  @override
  String get compressNoSpaceTitle => 'لا توجد مساحة كافية للنسخ';

  @override
  String get compressNoSpaceBody =>
      'تبقى صورك الأصلية كما هي. وفّر بعض المساحة ثم حاول مرة أخرى.';

  @override
  String get compressFailedTitle => 'تعذّر ضغط الصور';

  @override
  String get compressFailedBody =>
      'تبقى صورك الأصلية كما هي. لم تُنشأ أي نسخة.';

  @override
  String get compressNoAccessBody =>
      'تمت إزالة إذن الوصول إلى الصور. تبقى صورك الأصلية كما هي.';

  @override
  String get compressAllSmallTitle => 'الصور صغيرة بما يكفي بالفعل';

  @override
  String get compressAllSmallBody =>
      'لن يوفّر الضغط أي مساحة، لذا لم تُنشأ أي نسخة. تبقى صورك الأصلية كما هي.';

  @override
  String get homeToolsTitle => 'الأدوات';

  @override
  String get proFeatureCompress => 'ضغط الصور لتوفير المساحة';
}
