// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'สแกน';

  @override
  String get navHome => 'หน้าแรก';

  @override
  String get navTrash => 'ถังขยะ';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get reasonGroupExact => 'เหมือนกันทุกไบต์';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รูปที่คล้ายกัน $count รูป',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'รูปที่เก็บไว้เป็นรายการโปรด';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'รูปที่เก็บไว้เป็นต้นฉบับใน $bucket';
  }

  @override
  String get reasonKeepHighestResolution => 'รูปที่เก็บไว้มีความละเอียดสูงสุด';

  @override
  String reasonKeepSharpest(String size) {
    return 'รูปที่เก็บไว้คมชัดที่สุด $size';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'รูปที่เก็บไว้มีขนาดใหญ่ที่สุด $size';
  }

  @override
  String get reasonKeepEarliest => 'รูปที่เก็บไว้เป็นสำเนาที่เก่าที่สุด';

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
      other: '$seconds วินาที',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes นาที',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ชั่วโมง',
    );
    return '$count รูปที่ถ่ายภายใน $_temp0';
  }

  @override
  String storageFree(String size) {
    return 'ว่าง $size';
  }

  @override
  String storageUsed(String used, String total) {
    return 'ใช้ไป $used จาก $total';
  }

  @override
  String get categoryImages => 'รูปภาพ';

  @override
  String get categoryVideos => 'วิดีโอ';

  @override
  String get categoryAudio => 'เสียง';

  @override
  String get categoryOther => 'แอป ระบบ และอื่น ๆ';

  @override
  String get categoryNoPermission => 'ยังไม่ได้รับอนุญาต';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'รูปภาพ $images, วิดีโอ $videos, เสียง $audio, อื่น ๆ $other, ว่าง $free';
  }

  @override
  String get rulerAudioNotMeasured => 'ยังไม่ได้วัด';

  @override
  String get storageErrorBanner =>
      'อ่านพื้นที่เก็บข้อมูลไม่ได้ กำลังแสดงตัวเลขครั้งก่อน';

  @override
  String get storageErrorTitle => 'อ่านพื้นที่เก็บข้อมูลไม่ได้';

  @override
  String get storageErrorBody =>
      'เกิดข้อผิดพลาดขณะอ่านพื้นที่เก็บข้อมูลของโทรศัพท์ ลองอีกครั้ง';

  @override
  String get retryButton => 'ลองอีกครั้ง';

  @override
  String get loadingLabel => 'กำลังโหลด';

  @override
  String get scanTitle => 'กำลังสแกน';

  @override
  String get scanPreparing => 'กำลังเตรียม';

  @override
  String get scanStageIndexing => 'กำลังจัดทำดัชนีคลัง';

  @override
  String get scanStageQuickHash => 'กำลังเปรียบเทียบเนื้อหา';

  @override
  String get scanStageFullHash => 'กำลังยืนยันรูปที่ซ้ำกัน';

  @override
  String get scanStageBurst => 'กำลังค้นหารูปถ่ายต่อเนื่อง';

  @override
  String get scanStageAnalyze => 'กำลังวิเคราะห์ทีละรูป';

  @override
  String get scanStageCompare => 'กำลังเปรียบเทียบทั้งคลัง';

  @override
  String get scanBackgroundNotify =>
      'คุณออกจากหน้าจอนี้ได้ การสแกนยังทำงานต่อและแสดงในการแจ้งเตือน';

  @override
  String get scanBackground => 'คุณออกจากหน้าจอนี้ได้ การสแกนยังทำงานต่อ';

  @override
  String get scanNotifyButton => 'แสดงความคืบหน้าในการแจ้งเตือน';

  @override
  String get scanCancelButton => 'ยกเลิก';

  @override
  String get scanNotificationTitle => 'กำลังสแกนรูปภาพ';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'ความคืบหน้าการสแกน';

  @override
  String get compressNotificationTitle => 'กำลังบีบอัดรูปภาพ';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'ความคืบหน้าการบีบอัด';

  @override
  String get compressCancelButton => 'ยกเลิก';

  @override
  String get scanErrorTitle => 'การสแกนหยุดลง';

  @override
  String get scanNoAccessBody =>
      'สิทธิ์เข้าถึงรูปภาพถูกเพิกถอน ไม่มีสิ่งใดถูกลบ';

  @override
  String get scanFailedBody => 'เกิดข้อผิดพลาดระหว่างสแกน ไม่มีสิ่งใดถูกลบ';

  @override
  String get scanGrantAccessButton => 'อนุญาตการเข้าถึงอีกครั้ง';

  @override
  String get scanProgressLabel => 'ความคืบหน้าการสแกน';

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
  String get onboardingTitle => 'ดูว่าทำไมโทรศัพท์เต็ม';

  @override
  String get onboardingPermissionTitle =>
      'ต้องได้รับสิทธิ์เข้าถึงรูปภาพและวิดีโอ';

  @override
  String get onboardingPermissionBody => 'เพื่อวัดพื้นที่และหาไฟล์ซ้ำ';

  @override
  String get onboardingPrivacyTitle => 'รูปภาพไม่ออกจากโทรศัพท์';

  @override
  String get onboardingPrivacyBody => 'การวิเคราะห์ทั้งหมดทำงานบนโทรศัพท์';

  @override
  String get onboardingControlTitle => 'คุณเป็นผู้ตัดสินใจว่าจะลบอะไร';

  @override
  String get onboardingControlBody => 'จะไม่มีอะไรถูกลบจนกว่าคุณจะยืนยัน';

  @override
  String get onboardingAnalyticsTitle => 'ส่งข้อมูลแบบไม่ระบุตัวตน';

  @override
  String get onboardingAnalyticsBody =>
      'จำนวนการใช้งานและข้อผิดพลาด ไม่มีชื่อไฟล์หรือรูปภาพ';

  @override
  String get onboardingPolicyLink => 'นโยบายความเป็นส่วนตัว';

  @override
  String get onboardingLater => 'ไว้ทีหลัง';

  @override
  String get onboardingAllow => 'อนุญาตให้เข้าถึงรูปภาพและวิดีโอ';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รูปซ้ำ $count กลุ่ม · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'ผลการสแกนครั้งล่าสุด';

  @override
  String suggestionTrashTitle(String size) {
    return 'มี $size ค้างอยู่ในถังขยะ';
  }

  @override
  String get suggestionTrashBody => 'ยังกินพื้นที่จนกว่าจะลบถาวร';

  @override
  String get neverScannedTitle => 'ยังไม่เคยสแกน';

  @override
  String get neverScannedBody =>
      'สแกนเพื่อค้นหารูปซ้ำและรูปถ่ายต่อเนื่อง รูปจะไม่ออกจากอุปกรณ์ของคุณ';

  @override
  String get noDuplicatesTitle => 'ไม่พบรูปซ้ำ';

  @override
  String get noDuplicatesBody =>
      'การสแกนครั้งล่าสุดไม่พบรูปซ้ำหรือรูปถ่ายต่อเนื่อง';

  @override
  String get limitedAccessBanner =>
      'คุณอนุญาตเพียงบางรูป ตัวเลขและผลการสแกนจึงไม่ครบ';

  @override
  String get limitedAccessAllowAll => 'อนุญาตทั้งหมด';

  @override
  String get resultsTitle => 'ผลการสแกน';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'จะได้คืนจาก $count กลุ่ม',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ข้ามรายการที่อ่านไม่ได้ $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ตรวจดูรูป $count รูป',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'กรองกลุ่ม';

  @override
  String get filterAll => 'ทั้งหมด';

  @override
  String get filterExact => 'เหมือนกัน 100%';

  @override
  String get filterBurst => 'ถ่ายต่อเนื่อง';

  @override
  String get filterSimilar => 'คล้ายกัน';

  @override
  String groupTitleExact(String size) {
    return 'เหมือนกัน 100% · ได้คืน $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'ถ่ายต่อเนื่อง · ได้คืน $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'คล้ายกัน · ได้คืน $size';
  }

  @override
  String get groupSelectLabel => 'เลือกรูปทั้งหมดยกเว้นรูปที่เก็บไว้';

  @override
  String get thumbKeep => 'เก็บไว้';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'รูปที่ $position เก็บไว้ ยังไม่ได้เลือก',
      'selected': 'รูปที่ $position เลือกแล้ว',
      'other': 'รูปที่ $position ยังไม่ได้เลือก',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ดูอีก $count รูป',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'ไม่พบรูปซ้ำ';

  @override
  String get resultsHomeButton => 'กลับหน้าแรก';

  @override
  String get adLabel => 'โฆษณา';

  @override
  String get resultsErrorBody => 'อ่านผลการสแกนไม่ได้ ยังไม่มีอะไรถูกลบ';

  @override
  String get resultsRescanButton => 'สแกนอีกครั้ง';

  @override
  String get resultsFilterEmptyExact => 'ไม่เหลือกลุ่มที่เหมือนกัน 100%';

  @override
  String get resultsFilterEmptyBurst => 'ไม่เหลือกลุ่มถ่ายต่อเนื่อง';

  @override
  String get resultsFilterEmptyBody => 'กลุ่มอื่นยังอยู่';

  @override
  String get resultsShowAll => 'แสดงทั้งหมด';

  @override
  String get resultsSimilarButton => 'ค้นหารูปที่คล้ายกันในคลัง';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกไว้ $count รายการ',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => 'ค้นหารูปที่คล้ายกันในคลัง · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'ในถังขยะ $size ยังใช้พื้นที่อยู่จนกว่าจะลบถาวร';
  }

  @override
  String get similarTitle => 'รูปที่คล้ายกัน';

  @override
  String get whatIfTrashButton => 'ย้ายไปถังขยะ · เลิกทำได้ใน 30 วัน';

  @override
  String similarSummary(String groups) {
    return '$groups ยังไม่ได้เลือกรายการใด';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'ลบถาวร · ได้คืน $size ทันที';
  }

  @override
  String get similarEmptyTitle => 'ไม่พบรูปที่คล้ายกัน';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ล้าง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'กลับไปที่ผลลัพธ์';

  @override
  String get whatIfBarLabel => 'รายการที่เลือก';

  @override
  String get whatIfClose => 'ปิด';

  @override
  String get homeNoAccessTitle => 'ยังไม่มีสิทธิ์ดูรูปภาพ';

  @override
  String get homeNoAccessBody =>
      'อนุญาตการเข้าถึงเพื่อค้นหารูปซ้ำ รูปภาพจะไม่ออกจากเครื่อง';

  @override
  String get homeNoAccessButton => 'อนุญาตการเข้าถึง';

  @override
  String get audioNotGrantedNote =>
      'ยังไม่ได้อนุญาตเสียง ส่วนนี้จึงนับรวมใน “แอป ระบบ และอื่น ๆ”';

  @override
  String get viewProgressButton => 'ดูความคืบหน้า';

  @override
  String otherSheetTitle(String size) {
    return 'แอป ระบบ และอื่น ๆ · $size';
  }

  @override
  String get otherSheetIntro =>
      'พื้นที่ที่ใช้อยู่ที่เหลือหลังหักรูป วิดีโอ และเสียงออกแล้ว ประกอบด้วย:';

  @override
  String get otherSheetApps => 'แอปและข้อมูลของแอป';

  @override
  String get otherSheetSystem => 'ระบบปฏิบัติการ';

  @override
  String get otherSheetFiles => 'เอกสารและไฟล์อื่น ๆ';

  @override
  String get otherSheetNoListing =>
      'KeepSift ไม่ขอสิทธิ์เพื่อแสดงรายการส่วนนี้';

  @override
  String get otherSheetLimitedWarning =>
      'ส่วนนี้ยังรวมรูปและเสียงที่แอปไม่ได้รับอนุญาตให้เห็นอยู่';

  @override
  String get otherSheetPhotosWarning =>
      'ส่วนนี้ยังรวมรูปและวิดีโอที่แอปไม่ได้รับอนุญาตให้เห็นอยู่';

  @override
  String get otherSheetAudioWarning =>
      'ส่วนนี้ยังรวมเสียงที่แอปไม่ได้รับอนุญาตให้เห็นอยู่';

  @override
  String get otherSheetGotIt => 'เข้าใจแล้ว';

  @override
  String compareTitle(int position, int total) {
    return 'เปรียบเทียบ · $position / $total';
  }

  @override
  String get compareTitleSingle => 'รูปภาพ';

  @override
  String get comparePrevious => 'รูปก่อนหน้า';

  @override
  String get compareNext => 'รูปถัดไป';

  @override
  String get compareErrorTitle => 'เปิดรูปภาพไม่ได้';

  @override
  String get compareErrorBody => 'ไฟล์อาจถูกลบหรือเสียหาย';

  @override
  String get compareBack => 'กลับ';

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
      other: '$count รูป',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'กลุ่มรูปภาพ';

  @override
  String get groupKeepThis => 'เก็บรูปนี้ไว้';

  @override
  String groupSelectPhoto(int position) {
    return 'เลือกรูปที่ $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'ดูรูปที่ $position เก็บไว้',
      'other': 'ดูรูปที่ $position',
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
  String get groupEmptyTitle => 'ไม่มีกลุ่มนี้แล้ว';

  @override
  String get groupEmptyBody => 'รูปถูกลบหรือเปลี่ยนแปลงจากที่อื่น';

  @override
  String get groupEmptyButton => 'กลับไปที่ผลลัพธ์';

  @override
  String get groupErrorTitle => 'อ่านกลุ่มนี้ไม่ได้';

  @override
  String get groupErrorBody => 'ยังไม่มีอะไรถูกลบ';

  @override
  String get compareKeepLower => 'เก็บรูปด้านล่างแทน';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไปถังขยะแล้ว',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'พื้นที่จะยังไม่ว่างเพิ่มจนกว่าจะล้างถังขยะ หรือครบ 30 วันเป็นอย่างช้า';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'ย้ายแล้ว $done รายการ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'เหลือ $left รายการ',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ย้าย $count รายการไม่ได้ และยังอยู่ที่เดิม',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'ได้คืนทันที';

  @override
  String get cleanupHeldInTrash => 'ค้างอยู่ในถังขยะ';

  @override
  String get cleanupEmptyTrashButton => 'ล้างถังขยะ';

  @override
  String get cleanupUndoButton => 'เลิกทำ';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลองอีกครั้ง $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'เสร็จ';

  @override
  String get cleanupTrashing => 'กำลังย้ายไปถังขยะ';

  @override
  String get cleanupTrashFailed => 'ยังไม่ได้ย้ายรายการใดไปถังขยะ ลองอีกครั้ง';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการถาวรแล้ว',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return 'ว่าง $free จาก $total';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'ลบแล้ว $done รายการ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'เหลือ $left รายการ',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการไม่ได้ และยังอยู่ที่เดิม',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'กำลังลบ';

  @override
  String get cleanupDeleteFailed =>
      'เกิดปัญหาขณะลบ สแกนอีกครั้งเพื่ออัปเดตรายการ';

  @override
  String get cleanupRestoring => 'กำลังกู้คืน';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กู้คืน $count รายการแล้ว',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'กู้คืนแล้ว $done รายการ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'ยังอยู่ในถังขยะ $left รายการ',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed => 'กู้คืนไม่ได้ รายการยังอยู่ในถังขยะ';

  @override
  String get trashHeldNote =>
      'ค้างอยู่ในถังขยะ ยังใช้พื้นที่อยู่ ระบบจะลบถาวรภายใน 30 วัน';

  @override
  String get historyTitle => 'ประวัติการล้าง';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เหลือ $days วัน',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'รูปภาพ';

  @override
  String get trashItemVideo => 'วิดีโอ';

  @override
  String get trashEmptyTitle => 'ถังขยะว่างเปล่า';

  @override
  String get trashEmptyBody => 'รายการที่ย้ายมาที่นี่กู้คืนได้ภายใน 30 วัน';

  @override
  String get trashErrorTitle => 'อ่านถังขยะไม่ได้';

  @override
  String get trashErrorBody => 'ยังไม่มีอะไรเปลี่ยนแปลง';

  @override
  String get trashNoAccessTitle => 'ยังไม่ได้อนุญาตให้เข้าถึงรูปภาพและวิดีโอ';

  @override
  String get trashNoAccessBody =>
      'อนุญาตเพื่อดูว่ามีอะไรในถังขยะและใช้พื้นที่เท่าใด';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'เรียงตามขนาด ใหญ่สุดก่อน';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'เลือก $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'ยังไม่มีรูปภาพ';

  @override
  String get categoryEmptyPhotosBody =>
      'รูปภาพในโทรศัพท์เครื่องนี้จะแสดงที่นี่';

  @override
  String get categoryEmptyVideosTitle => 'ยังไม่มีวิดีโอ';

  @override
  String get categoryEmptyVideosBody =>
      'วิดีโอในโทรศัพท์เครื่องนี้จะแสดงที่นี่';

  @override
  String get categoryErrorTitle => 'อ่านรายการไม่ได้';

  @override
  String get categoryErrorBody => 'ลองอีกครั้งในอีกสักครู่';

  @override
  String get categoryMoreFailed => 'โหลดเพิ่มไม่ได้';

  @override
  String get categoryOpenFailed => 'ไม่มีแอปที่เปิดไฟล์นี้ได้';

  @override
  String get categoryNoAccessBody =>
      'อนุญาตการเข้าถึงเพื่อดูรูปภาพและวิดีโอเรียงตามขนาด';

  @override
  String get categoryAudioNoAccessTitle => 'ยังไม่ได้อนุญาตให้เข้าถึงเสียง';

  @override
  String get categoryAudioNoAccessBody =>
      'ใช้กับรายการนี้เท่านั้น ส่วนอื่นของแอปยังใช้งานได้ตามปกติ';

  @override
  String get categoryEmptyAudioTitle => 'ยังไม่มีไฟล์เสียง';

  @override
  String get categoryEmptyAudioBody =>
      'ไฟล์เสียงในโทรศัพท์เครื่องนี้จะแสดงที่นี่';

  @override
  String get categoryItemAudio => 'ไฟล์เสียง';

  @override
  String get trashSelectAll => 'เลือกทั้งหมด';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือกไว้ $count รายการ',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'รายการที่เลือก';

  @override
  String get trashRestoreButton => 'กู้คืน';

  @override
  String get trashActionsButton => 'ลบหรือกู้คืน';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ลบ $count รายการถาวรแล้ว',
    );
    return '$_temp0 · ได้คืน $size';
  }

  @override
  String get trashDeleteFailed => 'ลบไม่ได้ อ่านรายการใหม่แล้ว';

  @override
  String get historyFreedNote => 'ได้คืนจากการลบถาวร ไม่นับการย้ายไปถังขยะ';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · ได้คืน $size';
  }

  @override
  String get historyEmptyTitle => 'ยังไม่มีการล้างข้อมูล';

  @override
  String get historyEmptyBody => 'ทุกครั้งที่ลบหรือกู้คืนจะบันทึกไว้ที่นี่';

  @override
  String get historyErrorTitle => 'อ่านประวัติไม่ได้';

  @override
  String get historyErrorBody => 'รูปภาพของคุณไม่ได้รับผลกระทบ';

  @override
  String get settingsPolicyOffline =>
      'ไม่มีเครือข่าย จึงยังเปิดนโยบายความเป็นส่วนตัวไม่ได้';

  @override
  String get settingsAdChoices => 'ตัวเลือกความเป็นส่วนตัวของโฆษณา';

  @override
  String get settingsAdChoicesOffline =>
      'ไม่มีเครือข่าย จึงยังเปิดตัวเลือกความเป็นส่วนตัวของโฆษณาไม่ได้';

  @override
  String get languageTitle => 'ภาษา';

  @override
  String get languageSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get translationReportTitle => 'แจ้งคำแปลผิด';

  @override
  String get translationReportSubject => 'คำแปลผิดใน KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'หน้าจอ:\n\nข้อความที่ผิด:\n\nข้อความที่ควรเป็น:\n\n---\nภาษาของแอป: $language\nเวอร์ชันแอป: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'ซื้อครั้งเดียว ไม่มีค่าสมัครสมาชิก';

  @override
  String get proColFeature => 'ฟีเจอร์';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'รวมอยู่';

  @override
  String get proFeatureAnalysis => 'วิเคราะห์พื้นที่ What-if เหตุผล';

  @override
  String get proFeatureDuplicates => 'รูปซ้ำและรูปถ่ายต่อเนื่อง';

  @override
  String get proFeatureSimilar => 'รูปที่คล้ายกันทั้งคลัง';

  @override
  String get proFeatureAds => 'โฆษณา';

  @override
  String get proNotIncluded => 'ไม่รวม';

  @override
  String get proAdsFree => 'มี';

  @override
  String get proAdsPro => 'ไม่มี';

  @override
  String proBuyButton(String price) {
    return 'ซื้อครั้งเดียว · $price';
  }

  @override
  String get proPriceLoading => 'กำลังดึงราคา…';

  @override
  String get proPriceError => 'ดึงราคาไม่ได้ ตรวจสอบการเชื่อมต่อเครือข่าย';

  @override
  String get proPending =>
      'รายการซื้อรอดำเนินการ Pro จะเปิดเมื่อ Google Play ยืนยัน';

  @override
  String get proNotFound => 'ไม่พบรายการซื้อในบัญชีนี้';

  @override
  String get proRestoreFailed => 'เชื่อมต่อ Google Play ไม่ได้ ลองอีกครั้ง';

  @override
  String get proBuyFailed => 'ซื้อไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get proSuccessTitle => 'เปิด KeepSift Pro แล้ว';

  @override
  String get proSuccessBody => 'ปิดโฆษณาแล้ว';

  @override
  String get proContinue => 'ต่อไป';

  @override
  String get proRestoreButton => 'กู้คืนการซื้อ';

  @override
  String get proClose => 'ปิด';

  @override
  String get settingsProSubtitle => 'ไม่มีโฆษณา ซื้อครั้งเดียว';

  @override
  String get settingsProOwned => 'เปิดใช้แล้ว ไม่มีโฆษณา';

  @override
  String get settingsProPending => 'กำลังรอ Google Play ยืนยัน';

  @override
  String get proRestoredSnack => 'กู้คืน Pro แล้ว';

  @override
  String get settingsSensitivityTitle => 'ความไวของรูปที่คล้ายกัน';

  @override
  String get settingsSensitivityBody => 'ยิ่งเข้มงวด ยิ่งพลาดน้อยลง';

  @override
  String get settingsSensitivityLabel => 'ความไว';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'บีบอัดรูปภาพ';

  @override
  String get compressLevelLabel => 'ระดับการบีบอัด';

  @override
  String get compressLevelSafe => 'ปลอดภัย';

  @override
  String get compressLevelBalanced => 'สมดุล';

  @override
  String get compressLevelMax => 'สูงสุด';

  @override
  String get compressDescSafe =>
      'คงความละเอียดเต็ม วันที่ และรายละเอียดของแต่ละรูป';

  @override
  String get compressDescBalanced =>
      'ลดขนาดพอประมาณ และคงวันที่กับรายละเอียดของแต่ละรูป';

  @override
  String get compressDescMax =>
      'ได้ไฟล์เล็กที่สุด และคงวันที่กับรายละเอียดของแต่ละรูป รายละเอียดเล็กน้อยอาจนุ่มลง';

  @override
  String get compressFilterLabel => 'สถานะการบีบอัด';

  @override
  String get compressFilterNot => 'ยังไม่บีบอัด';

  @override
  String get compressFilterDone => 'บีบอัดแล้ว';

  @override
  String get compressDoneNote =>
      'รวมรูปต้นฉบับที่บีบอัดแล้วและสำเนา บีบอัดซ้ำไม่ได้';

  @override
  String get compressBadge => 'บีบอัดแล้ว';

  @override
  String compressPhotoDone(int position) {
    return 'รูปที่ $position บีบอัดแล้ว';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → ประมาณ $after';
  }

  @override
  String get compressKept => 'รูปต้นฉบับของคุณจะไม่ถูกแตะต้อง';

  @override
  String get compressPick => 'เลือกรูปเพื่อดูค่าประมาณ';

  @override
  String get compressEstimating => 'กำลังบีบอัดรูปจำนวนหนึ่งเพื่อประมาณ…';

  @override
  String get compressEstimateFailed => 'ประมาณพื้นที่ที่ประหยัดไม่ได้';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บีบอัด $count รูป',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => 'กำลังสแกนอยู่ บีบอัดได้เมื่อสแกนเสร็จ';

  @override
  String get compressNoLocation =>
      'สำเนาที่บีบอัดจะไม่เก็บสถานที่ถ่ายภาพ เพราะไม่ได้อนุญาตให้อ่านตำแหน่งในรูป';

  @override
  String get compressAllow => 'อนุญาต';

  @override
  String get compressEmptyTitle => 'ไม่มีรูปให้บีบอัด';

  @override
  String get compressEmptyBody =>
      'รูปของคุณเล็กอยู่แล้ว หรือไม่ได้อนุญาตให้เข้าถึง';

  @override
  String get compressAllDoneTitle => 'ไม่มีรูปให้บีบอัดแล้ว';

  @override
  String get compressAllDoneBody => 'รูปที่บีบอัดแล้วอยู่ใน บีบอัดแล้ว';

  @override
  String get compressViewDone => 'ดูรูปที่บีบอัดแล้ว';

  @override
  String get compressErrorTitle => 'อ่านรูปของคุณไม่ได้';

  @override
  String get compressErrorBody => 'ไม่มีไฟล์ถูกสร้างหรือลบ';

  @override
  String get compressBusy => 'กำลังสแกนอยู่ ลองอีกครั้งเมื่อสแกนเสร็จ';

  @override
  String get compressStartFailed => 'เริ่มบีบอัดไม่ได้ ลองอีกครั้ง';

  @override
  String get compressRunTitle => 'กำลังบีบอัด';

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
  String get compressPreparing => 'กำลังเตรียม';

  @override
  String get compressProgressLabel => 'ความคืบหน้าการบีบอัด';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'สร้างสำเนาที่บีบอัดแล้ว $count รูป',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'บันทึกไว้ใน Pictures/KeepSift';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'บีบอัดแล้ว $done รูป ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: 'ข้าม $skipped รูป',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อ่าน $count รูปไม่ได้',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รูปเล็กพอแล้ว บีบอัดต่อก็ไม่ช่วยลดขนาด',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'หยุดหลังจาก $count รูป',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'พื้นที่เต็มหลังจาก $count รูป',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เก็บสำเนาที่สร้างแล้ว $count รูปไว้',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'ย้ายต้นฉบับไปถังขยะ แล้วลบถาวรเพื่อให้มีพื้นที่เพิ่ม';

  @override
  String get compressResultNoAccess => 'สิทธิ์เข้าถึงรูปภาพถูกเพิกถอน';

  @override
  String get compressResultFailed => 'เกิดข้อผิดพลาดระหว่างบีบอัด';

  @override
  String get compressResultOriginals => 'ต้นฉบับ ไม่เปลี่ยนแปลง';

  @override
  String get compressResultCopies => 'สำเนาใหม่';

  @override
  String compressResultExtra(String size) {
    return 'ตอนนี้เครื่องใช้พื้นที่เพิ่มขึ้น $size พื้นที่จะลดลงก็ต่อเมื่อลบต้นฉบับถาวรแล้ว';
  }

  @override
  String get compressTrashOriginalsButton => 'ย้ายต้นฉบับไปถังขยะ';

  @override
  String get compressKeepOriginalsButton => 'เก็บต้นฉบับไว้';

  @override
  String get compressCopiesGone =>
      'สำเนาที่บีบอัดหายไปหรือถูกเปลี่ยน ต้นฉบับจึงยังอยู่';

  @override
  String get compressNoSpaceTitle => 'พื้นที่ไม่พอสำหรับสำเนา';

  @override
  String get compressNoSpaceBody =>
      'รูปต้นฉบับของคุณไม่ถูกแตะต้อง เพิ่มพื้นที่ว่างแล้วลองอีกครั้ง';

  @override
  String get compressFailedTitle => 'บีบอัดรูปไม่ได้';

  @override
  String get compressFailedBody =>
      'รูปต้นฉบับของคุณไม่ถูกแตะต้อง ไม่มีการสร้างสำเนา';

  @override
  String get compressNoAccessBody =>
      'สิทธิ์เข้าถึงรูปภาพถูกเพิกถอน รูปต้นฉบับของคุณไม่ถูกแตะต้อง';

  @override
  String get compressAllSmallTitle => 'รูปเล็กพอแล้ว';

  @override
  String get compressAllSmallBody =>
      'บีบอัดแล้วไม่ช่วยประหยัดพื้นที่ จึงไม่มีการสร้างสำเนา รูปต้นฉบับของคุณไม่ถูกแตะต้อง';

  @override
  String get homeToolsTitle => 'เครื่องมือ';

  @override
  String get proFeatureCompress => 'บีบอัดรูปภาพเพื่อประหยัดพื้นที่';
}
