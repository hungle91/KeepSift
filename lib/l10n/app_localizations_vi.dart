// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Quét';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navTrash => 'Thùng rác';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get reasonGroupExact => 'Giống nhau từng byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh tương tự.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'Ảnh được giữ là ảnh yêu thích.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'Giữ bản gốc trong $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'Ảnh được giữ có độ phân giải cao nhất.';

  @override
  String reasonKeepSharpest(String size) {
    return 'Ảnh được giữ nét nhất, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'Ảnh được giữ có dung lượng lớn nhất, $size.';
  }

  @override
  String get reasonKeepEarliest => 'Ảnh được giữ là bản sớm nhất.';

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
      other: '$seconds giây',
    );
    return '$count ảnh chụp trong $_temp0.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes phút',
    );
    return '$count ảnh chụp trong $_temp0.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours giờ',
    );
    return '$count ảnh chụp trong $_temp0.';
  }

  @override
  String storageFree(String size) {
    return 'Còn trống $size';
  }

  @override
  String storageUsed(String used, String total) {
    return 'Đã dùng $used trong $total';
  }

  @override
  String get categoryImages => 'Ảnh';

  @override
  String get categoryVideos => 'Video';

  @override
  String get categoryAudio => 'Âm thanh';

  @override
  String get categoryOther => 'Ứng dụng, hệ thống, khác';

  @override
  String get categoryNoPermission => 'Chưa cấp quyền';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Ảnh $images, video $videos, âm thanh $audio, khác $other, trống $free';
  }

  @override
  String get rulerAudioNotMeasured => 'chưa đo';

  @override
  String get storageErrorBanner =>
      'Không đọc được dung lượng máy. Đang hiện số liệu lần trước.';

  @override
  String get storageErrorTitle => 'Không đọc được dung lượng';

  @override
  String get storageErrorBody => 'Có lỗi khi đọc dung lượng máy. Hãy thử lại.';

  @override
  String get retryButton => 'Thử lại';

  @override
  String get loadingLabel => 'Đang tải';
}
