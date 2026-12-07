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
  String get homeNoAccessTitle => 'ยังไม่มีสิทธิ์ดูรูปภาพ';

  @override
  String get homeNoAccessBody =>
      'อนุญาตการเข้าถึงเพื่อค้นหารูปซ้ำ รูปภาพจะไม่ออกจากเครื่อง';

  @override
  String get homeNoAccessButton => 'อนุญาตการเข้าถึง';

  @override
  String get audioNotGrantedNote =>
      'ยังไม่ได้อนุญาตเสียง ส่วนนี้จึงนับรวมใน “แอป ระบบ และอื่นๆ”';

  @override
  String get viewProgressButton => 'ดูความคืบหน้า';
}
