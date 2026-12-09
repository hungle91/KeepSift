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
    return 'Ảnh được giữ là bản gốc trong $bucket.';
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

  @override
  String get scanTitle => 'Đang quét';

  @override
  String get scanPreparing => 'Đang chuẩn bị';

  @override
  String get scanStageIndexing => 'Lập chỉ mục thư viện';

  @override
  String get scanStageQuickHash => 'So sánh nội dung';

  @override
  String get scanStageFullHash => 'Xác nhận ảnh trùng';

  @override
  String get scanStageBurst => 'Tìm ảnh chụp liên tiếp';

  @override
  String get scanStageAnalyze => 'Phân tích từng ảnh';

  @override
  String get scanStageCompare => 'So sánh toàn thư viện';

  @override
  String get scanBackgroundNotify =>
      'Bạn có thể rời màn hình này. Việc quét vẫn chạy và hiện ở thông báo.';

  @override
  String get scanBackground =>
      'Bạn có thể rời màn hình này, việc quét vẫn chạy.';

  @override
  String get scanNotifyButton => 'Báo tiến trình ở thông báo';

  @override
  String get scanCancelButton => 'Huỷ';

  @override
  String get scanNotificationTitle => 'Đang quét ảnh';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Tiến trình quét';

  @override
  String get compressNotificationTitle => 'Đang nén ảnh';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Tiến trình nén';

  @override
  String get compressCancelButton => 'Huỷ';

  @override
  String get scanErrorTitle => 'Quét bị dừng';

  @override
  String get scanNoAccessBody =>
      'Quyền truy cập ảnh đã bị thu hồi. Chưa có gì bị xoá.';

  @override
  String get scanFailedBody => 'Quá trình quét gặp lỗi. Chưa có gì bị xoá.';

  @override
  String get scanGrantAccessButton => 'Cấp lại quyền';

  @override
  String get scanProgressLabel => 'Tiến trình quét';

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
  String get onboardingTitle => 'Xem vì sao máy đầy';

  @override
  String get onboardingPermissionTitle => 'Cần quyền xem ảnh và video';

  @override
  String get onboardingPermissionBody => 'Để đo dung lượng và tìm ảnh trùng.';

  @override
  String get onboardingPrivacyTitle => 'Ảnh không rời máy';

  @override
  String get onboardingPrivacyBody => 'Mọi phân tích chạy trên điện thoại.';

  @override
  String get onboardingControlTitle => 'Bạn quyết định xoá gì';

  @override
  String get onboardingControlBody =>
      'Không có gì bị xoá khi chưa được xác nhận.';

  @override
  String get onboardingAnalyticsTitle => 'Gửi dữ liệu ẩn danh';

  @override
  String get onboardingAnalyticsBody =>
      'Số lần dùng và lỗi, không có tên tệp hay ảnh.';

  @override
  String get onboardingPolicyLink => 'Chính sách quyền riêng tư';

  @override
  String get onboardingLater => 'Để sau';

  @override
  String get onboardingAllow => 'Cho phép xem ảnh và video';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nhóm ảnh trùng · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'Kết quả lần quét gần nhất';

  @override
  String suggestionTrashTitle(String size) {
    return 'Thùng rác đang giữ $size';
  }

  @override
  String get suggestionTrashBody => 'Vẫn chiếm chỗ đến khi xoá vĩnh viễn';

  @override
  String get neverScannedTitle => 'Chưa quét lần nào';

  @override
  String get neverScannedBody =>
      'Quét để tìm ảnh trùng và ảnh chụp liên tiếp. Ảnh không rời máy.';

  @override
  String get noDuplicatesTitle => 'Không có ảnh trùng';

  @override
  String get noDuplicatesBody =>
      'Lần quét gần nhất không tìm thấy ảnh trùng hay ảnh chụp liên tiếp.';

  @override
  String get limitedAccessBanner =>
      'Bạn mới cho phép một số ảnh. Số liệu và kết quả quét chưa đầy đủ.';

  @override
  String get limitedAccessAllowAll => 'Cho phép tất cả';

  @override
  String get resultsTitle => 'Kết quả quét';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'có thể lấy lại từ $count nhóm',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bỏ qua $count mục không đọc được',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xem $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Lọc nhóm';

  @override
  String get filterAll => 'Tất cả';

  @override
  String get filterExact => 'Trùng 100%';

  @override
  String get filterBurst => 'Chụp liên tiếp';

  @override
  String get filterSimilar => 'Tương tự';

  @override
  String groupTitleExact(String size) {
    return 'Trùng 100% · lấy lại $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Chụp liên tiếp · lấy lại $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Tương tự · lấy lại $size';
  }

  @override
  String get groupSelectLabel => 'Chọn các ảnh trừ ảnh giữ';

  @override
  String get thumbKeep => 'Giữ';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Ảnh $position, giữ lại, chưa chọn',
      'selected': 'Ảnh $position, đã chọn',
      'other': 'Ảnh $position, chưa chọn',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Xem thêm $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'Không tìm thấy ảnh trùng';

  @override
  String get resultsHomeButton => 'Về Trang chủ';

  @override
  String get adLabel => 'Quảng cáo';

  @override
  String get resultsErrorBody =>
      'Không đọc được kết quả quét. Chưa có gì bị xoá.';

  @override
  String get resultsRescanButton => 'Quét lại';

  @override
  String get resultsFilterEmptyExact => 'Không còn nhóm trùng 100%';

  @override
  String get resultsFilterEmptyBurst => 'Không còn nhóm chụp liên tiếp';

  @override
  String get resultsFilterEmptyBody => 'Các nhóm khác vẫn còn.';

  @override
  String get resultsShowAll => 'Xem tất cả';

  @override
  String get resultsSimilarButton => 'Tìm ảnh tương tự toàn thư viện';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count mục',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => 'Tìm ảnh tương tự toàn thư viện · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'Trong thùng rác, $size vẫn chiếm chỗ đến khi xoá vĩnh viễn.';
  }

  @override
  String get similarTitle => 'Ảnh tương tự';

  @override
  String get whatIfTrashButton =>
      'Chuyển vào thùng rác · hoàn tác trong 30 ngày';

  @override
  String similarSummary(String groups) {
    return '$groups. Không chọn sẵn.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Xoá vĩnh viễn · giải phóng ngay $size';
  }

  @override
  String get similarEmptyTitle => 'Không tìm thấy ảnh tương tự';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dọn $count mục',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Về kết quả';

  @override
  String get whatIfBarLabel => 'Mục đã chọn';

  @override
  String get whatIfClose => 'Đóng';

  @override
  String get homeNoAccessTitle => 'Chưa có quyền xem ảnh';

  @override
  String get homeNoAccessBody =>
      'Cho phép để tìm ảnh trùng. Ảnh không rời máy.';

  @override
  String get homeNoAccessButton => 'Cấp quyền';

  @override
  String get audioNotGrantedNote =>
      'Chưa cấp quyền âm thanh nên phần này đang tính vào “Ứng dụng, hệ thống, khác”.';

  @override
  String get viewProgressButton => 'Xem tiến trình';

  @override
  String otherSheetTitle(String size) {
    return 'Ứng dụng, hệ thống, khác · $size';
  }

  @override
  String get otherSheetIntro =>
      'Phần còn lại sau khi trừ ảnh, video và âm thanh khỏi dung lượng đã dùng. Gồm:';

  @override
  String get otherSheetApps => 'Ứng dụng và dữ liệu của chúng';

  @override
  String get otherSheetSystem => 'Hệ điều hành';

  @override
  String get otherSheetFiles => 'Tài liệu và tệp khác';

  @override
  String get otherSheetNoListing =>
      'KeepSift không xin quyền để liệt kê phần này.';

  @override
  String get otherSheetLimitedWarning =>
      'Hiện phần này còn gồm ảnh và âm thanh mà app chưa được phép xem.';

  @override
  String get otherSheetPhotosWarning =>
      'Hiện phần này còn gồm ảnh và video mà app chưa được phép xem.';

  @override
  String get otherSheetAudioWarning =>
      'Hiện phần này còn gồm âm thanh mà app chưa được phép xem.';

  @override
  String get otherSheetGotIt => 'Đã hiểu';

  @override
  String compareTitle(int position, int total) {
    return 'So sánh · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Ảnh';

  @override
  String get comparePrevious => 'Ảnh trước';

  @override
  String get compareNext => 'Ảnh sau';

  @override
  String get compareErrorTitle => 'Không mở được ảnh';

  @override
  String get compareErrorBody => 'Tệp có thể đã bị xoá hoặc hỏng.';

  @override
  String get compareBack => 'Quay lại';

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
      other: '$count ảnh',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Nhóm ảnh';

  @override
  String get groupKeepThis => 'Giữ ảnh này';

  @override
  String groupSelectPhoto(int position) {
    return 'Chọn ảnh $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Xem ảnh $position, đang giữ',
      'other': 'Xem ảnh $position',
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
  String get groupEmptyTitle => 'Nhóm này không còn';

  @override
  String get groupEmptyBody => 'Ảnh đã được xoá hoặc đổi ở nơi khác.';

  @override
  String get groupEmptyButton => 'Về kết quả';

  @override
  String get groupErrorTitle => 'Không đọc được nhóm này';

  @override
  String get groupErrorBody => 'Chưa có gì bị xoá.';

  @override
  String get compareKeepLower => 'Giữ ảnh dưới thay cho ảnh trên';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chuyển $count mục vào thùng rác',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'Máy chưa trống thêm cho đến khi dọn thùng rác hoặc sau tối đa 30 ngày.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Đã chuyển $done mục, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'còn $left mục',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục không chuyển được và vẫn ở chỗ cũ.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Đã giải phóng ngay';

  @override
  String get cleanupHeldInTrash => 'Đang giữ trong thùng rác';

  @override
  String get cleanupEmptyTrashButton => 'Dọn thùng rác';

  @override
  String get cleanupUndoButton => 'Hoàn tác';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thử lại $count mục',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Xong';

  @override
  String get cleanupTrashing => 'Đang chuyển vào thùng rác';

  @override
  String get cleanupTrashFailed =>
      'Chưa chuyển mục nào vào thùng rác. Hãy thử lại.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xoá vĩnh viễn $count mục',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return 'Còn trống $free trong $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Đã xoá $done mục, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'còn $left mục',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mục không xoá được và vẫn ở chỗ cũ.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Đang xoá vĩnh viễn';

  @override
  String get cleanupDeleteFailed =>
      'Có lỗi khi xoá. Quét lại để cập nhật danh sách.';

  @override
  String get cleanupRestoring => 'Đang khôi phục';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã khôi phục $count mục',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Đã khôi phục $done mục, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left mục vẫn ở thùng rác',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Không khôi phục được. Các mục vẫn ở thùng rác.';

  @override
  String get trashHeldNote =>
      'đang giữ trong thùng rác, vẫn chiếm chỗ. Hệ thống xoá vĩnh viễn sau tối đa 30 ngày.';

  @override
  String get historyTitle => 'Lịch sử dọn';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'còn $days ngày',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Ảnh';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'Thùng rác trống';

  @override
  String get trashEmptyBody =>
      'Mục bạn chuyển vào đây khôi phục được trong 30 ngày.';

  @override
  String get trashErrorTitle => 'Không đọc được thùng rác';

  @override
  String get trashErrorBody => 'Chưa có gì bị thay đổi.';

  @override
  String get trashNoAccessTitle => 'Chưa cho phép xem ảnh và video';

  @override
  String get trashNoAccessBody =>
      'Cho phép để thấy các mục trong thùng rác và dung lượng chúng đang giữ.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Sắp theo dung lượng, lớn nhất trước.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Chọn $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'Chưa có ảnh';

  @override
  String get categoryEmptyPhotosBody => 'Ảnh trên máy sẽ hiện ở đây.';

  @override
  String get categoryEmptyVideosTitle => 'Chưa có video';

  @override
  String get categoryEmptyVideosBody => 'Video trên máy sẽ hiện ở đây.';

  @override
  String get categoryErrorTitle => 'Không đọc được danh sách';

  @override
  String get categoryErrorBody => 'Thử lại sau giây lát.';

  @override
  String get categoryMoreFailed => 'Không tải thêm được';

  @override
  String get categoryOpenFailed => 'Không có ứng dụng nào mở được tệp này.';

  @override
  String get categoryNoAccessBody =>
      'Cho phép truy cập để xem ảnh và video theo dung lượng.';

  @override
  String get categoryAudioNoAccessTitle => 'Cần quyền xem tệp âm thanh';

  @override
  String get categoryAudioNoAccessBody =>
      'Chỉ dùng cho danh mục này. Phần khác của app vẫn chạy bình thường.';

  @override
  String get categoryEmptyAudioTitle => 'Chưa có tệp âm thanh';

  @override
  String get categoryEmptyAudioBody => 'Tệp âm thanh trên máy sẽ hiện ở đây.';

  @override
  String get categoryItemAudio => 'Tệp âm thanh';

  @override
  String get trashSelectAll => 'Chọn tất cả';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã chọn $count mục',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Mục đã chọn';

  @override
  String get trashRestoreButton => 'Khôi phục';

  @override
  String get trashActionsButton => 'Xoá vĩnh viễn hoặc khôi phục';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã xoá vĩnh viễn $count mục',
    );
    return '$_temp0 · giải phóng $size';
  }

  @override
  String get trashDeleteFailed => 'Không xoá được. Danh sách đã được đọc lại.';

  @override
  String get historyFreedNote =>
      'đã giải phóng bằng xoá vĩnh viễn. Không tính phần chuyển vào thùng rác.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · giải phóng $size';
  }

  @override
  String get historyEmptyTitle => 'Chưa có lần dọn nào';

  @override
  String get historyEmptyBody =>
      'Mỗi lần xoá hoặc khôi phục sẽ được ghi ở đây.';

  @override
  String get historyErrorTitle => 'Không đọc được lịch sử';

  @override
  String get historyErrorBody => 'Ảnh của bạn không bị ảnh hưởng.';

  @override
  String get settingsPolicyOffline =>
      'Không có mạng nên chưa mở được chính sách quyền riêng tư.';

  @override
  String get settingsAdChoices => 'Lựa chọn quyền riêng tư về quảng cáo';

  @override
  String get settingsAdChoicesOffline =>
      'Không có mạng nên chưa mở được lựa chọn quyền riêng tư về quảng cáo.';

  @override
  String get languageTitle => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get translationReportTitle => 'Báo lỗi bản dịch';

  @override
  String get translationReportSubject => 'Lỗi bản dịch KeepSift';

  @override
  String translationReportBody(String language, String version) {
    return 'Màn hình:\n\nChữ bị sai:\n\nNên sửa thành:\n\n---\nNgôn ngữ app: $language\nPhiên bản app: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'Mua một lần, không thuê bao.';

  @override
  String get proColFeature => 'Tính năng';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Có';

  @override
  String get proFeatureAnalysis => 'Phân tích dung lượng, What-if, lý do';

  @override
  String get proFeatureDuplicates => 'Ảnh trùng và chụp liên tiếp';

  @override
  String get proFeatureSimilar => 'Ảnh tương tự toàn thư viện';

  @override
  String get proFeatureAds => 'Quảng cáo';

  @override
  String get proNotIncluded => 'Không có';

  @override
  String get proAdsFree => 'Có';

  @override
  String get proAdsPro => 'Không';

  @override
  String proBuyButton(String price) {
    return 'Mua một lần · $price';
  }

  @override
  String get proPriceLoading => 'Đang lấy giá…';

  @override
  String get proPriceError => 'Không lấy được giá. Kiểm tra kết nối mạng.';

  @override
  String get proPending =>
      'Giao dịch đang chờ. Pro sẽ mở khoá khi Google Play xác nhận.';

  @override
  String get proNotFound => 'Không tìm thấy giao dịch mua trên tài khoản này.';

  @override
  String get proRestoreFailed => 'Không kết nối được Google Play. Hãy thử lại.';

  @override
  String get proBuyFailed => 'Không mua được. Hãy thử lại.';

  @override
  String get proSuccessTitle => 'Đã mở khoá KeepSift Pro';

  @override
  String get proSuccessBody => 'Quảng cáo đã tắt.';

  @override
  String get proContinue => 'Tiếp tục';

  @override
  String get proRestoreButton => 'Khôi phục giao dịch mua';

  @override
  String get proClose => 'Đóng';

  @override
  String get settingsProSubtitle => 'Bỏ quảng cáo, mua một lần';

  @override
  String get settingsProOwned => 'Đã mở khoá. Không quảng cáo.';

  @override
  String get settingsProPending => 'Đang chờ Google Play xác nhận';

  @override
  String get proRestoredSnack => 'Đã khôi phục Pro';

  @override
  String get settingsSensitivityTitle => 'Độ nhạy ảnh tương tự';

  @override
  String get settingsSensitivityBody => 'Chặt chẽ hơn thì ít nhầm hơn.';

  @override
  String get settingsSensitivityLabel => 'Độ nhạy';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Nén ảnh';

  @override
  String get compressLevelLabel => 'Mức nén';

  @override
  String get compressLevelSafe => 'An toàn';

  @override
  String get compressLevelBalanced => 'Cân bằng';

  @override
  String get compressLevelMax => 'Tối đa';

  @override
  String get compressDescSafe =>
      'Giữ độ phân giải, ngày chụp và thông tin của từng ảnh.';

  @override
  String get compressDescBalanced =>
      'Giảm kích thước vừa phải, giữ ngày chụp và thông tin ảnh.';

  @override
  String get compressDescMax =>
      'Tạo tệp nhỏ nhất, giữ ngày chụp và thông tin ảnh. Chi tiết nhỏ có thể mờ đi.';

  @override
  String get compressFilterLabel => 'Trạng thái nén';

  @override
  String get compressFilterNot => 'Chưa nén';

  @override
  String get compressFilterDone => 'Đã nén';

  @override
  String get compressDoneNote =>
      'Gồm ảnh gốc đã nén và bản nén. Không chọn nén lại được.';

  @override
  String get compressBadge => 'Đã nén';

  @override
  String compressPhotoDone(int position) {
    return 'Ảnh $position, đã nén';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → khoảng $after';
  }

  @override
  String get compressKept => 'Ảnh gốc được giữ nguyên.';

  @override
  String get compressPick => 'Chọn ảnh để xem ước tính.';

  @override
  String get compressEstimating => 'Đang nén thử vài ảnh để ước tính…';

  @override
  String get compressEstimateFailed =>
      'Không ước tính được dung lượng tiết kiệm.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nén $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => 'Đang quét. Nén được sau khi quét xong.';

  @override
  String get compressNoLocation =>
      'Bản nén sẽ không giữ vị trí chụp vì chưa cho phép đọc vị trí trong ảnh.';

  @override
  String get compressAllow => 'Cho phép';

  @override
  String get compressEmptyTitle => 'Không có ảnh để nén';

  @override
  String get compressEmptyBody => 'Ảnh đã đủ nhỏ hoặc chưa được cấp quyền.';

  @override
  String get compressAllDoneTitle => 'Không còn ảnh chưa nén';

  @override
  String get compressAllDoneBody => 'Ảnh đã nén nằm ở mục Đã nén.';

  @override
  String get compressViewDone => 'Xem ảnh đã nén';

  @override
  String get compressErrorTitle => 'Không đọc được ảnh';

  @override
  String get compressErrorBody => 'Chưa có tệp nào được tạo hay xoá.';

  @override
  String get compressBusy => 'Đang quét. Thử lại khi quét xong.';

  @override
  String get compressStartFailed => 'Không bắt đầu nén được. Hãy thử lại.';

  @override
  String get compressRunTitle => 'Đang nén';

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
  String get compressPreparing => 'Đang chuẩn bị';

  @override
  String get compressProgressLabel => 'Tiến trình nén';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã tạo $count bản nén',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Lưu ở Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Nén được $done ảnh, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped ảnh bị bỏ qua',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh không đọc được.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ảnh đã đủ nhỏ, nén không giảm thêm.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã dừng sau $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hết chỗ sau $count ảnh',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bản nén đã tạo được giữ lại.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Chuyển ảnh gốc vào thùng rác rồi xoá vĩnh viễn để có thêm chỗ.';

  @override
  String get compressResultNoAccess => 'Quyền truy cập ảnh đã bị thu hồi.';

  @override
  String get compressResultFailed => 'Có lỗi xảy ra khi nén.';

  @override
  String get compressResultOriginals => 'Ảnh gốc, còn nguyên';

  @override
  String get compressResultCopies => 'Bản nén mới';

  @override
  String compressResultExtra(String size) {
    return 'Hiện máy dùng thêm $size. Dung lượng chỉ giảm sau khi ảnh gốc bị xoá vĩnh viễn.';
  }

  @override
  String get compressTrashOriginalsButton => 'Chuyển ảnh gốc vào thùng rác';

  @override
  String get compressKeepOriginalsButton => 'Giữ ảnh gốc';

  @override
  String get compressCopiesGone =>
      'Bản nén đã mất hoặc bị thay đổi nên ảnh gốc được giữ lại.';

  @override
  String get compressNoSpaceTitle => 'Không đủ chỗ để ghi bản nén';

  @override
  String get compressNoSpaceBody =>
      'Ảnh gốc còn nguyên. Giải phóng thêm dung lượng rồi thử lại.';

  @override
  String get compressFailedTitle => 'Không nén được ảnh';

  @override
  String get compressFailedBody =>
      'Ảnh gốc còn nguyên. Chưa có bản nén nào được tạo.';

  @override
  String get compressNoAccessBody =>
      'Quyền truy cập ảnh đã bị thu hồi. Ảnh gốc còn nguyên.';

  @override
  String get compressAllSmallTitle => 'Ảnh đã đủ nhỏ';

  @override
  String get compressAllSmallBody =>
      'Nén không giảm thêm dung lượng nên không tạo bản nén. Ảnh gốc còn nguyên.';

  @override
  String get homeToolsTitle => 'Công cụ';

  @override
  String get proFeatureCompress => 'Nén ảnh để tiết kiệm dung lượng';
}
