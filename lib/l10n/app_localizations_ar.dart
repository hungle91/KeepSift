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
  String get onboardingAnalyticsTitle => 'إرسال بيانات مجهولة';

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
}
