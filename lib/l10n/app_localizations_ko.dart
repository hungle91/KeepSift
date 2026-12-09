// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => '스캔';

  @override
  String get navHome => '홈';

  @override
  String get navTrash => '휴지통';

  @override
  String get navSettings => '설정';

  @override
  String get reasonGroupExact => '바이트 단위까지 동일합니다.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '비슷한 사진 $count장.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => '유지할 사진은 즐겨찾기 사진입니다.';

  @override
  String reasonKeepOriginal(String bucket) {
    return '유지할 사진은 $bucket의 원본입니다.';
  }

  @override
  String get reasonKeepHighestResolution => '유지할 사진의 해상도가 가장 높습니다.';

  @override
  String reasonKeepSharpest(String size) {
    return '유지할 사진이 가장 선명합니다($size).';
  }

  @override
  String reasonKeepLargest(String size) {
    return '유지할 사진이 가장 큽니다($size).';
  }

  @override
  String get reasonKeepEarliest => '유지할 사진은 가장 오래된 사본입니다.';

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
      other: '$seconds초',
    );
    return '$_temp0 안에 찍은 사진 $count장.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
    );
    return '$_temp0 안에 찍은 사진 $count장.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
    );
    return '$_temp0 안에 찍은 사진 $count장.';
  }

  @override
  String storageFree(String size) {
    return '$size 남음';
  }

  @override
  String storageUsed(String used, String total) {
    return '$total 중 $used 사용';
  }

  @override
  String get categoryImages => '사진';

  @override
  String get categoryVideos => '동영상';

  @override
  String get categoryAudio => '오디오';

  @override
  String get categoryOther => '앱, 시스템 및 기타';

  @override
  String get categoryNoPermission => '권한 없음';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return '사진 $images, 동영상 $videos, 오디오 $audio, 기타 $other, 남음 $free';
  }

  @override
  String get rulerAudioNotMeasured => '측정 안 됨';

  @override
  String get storageErrorBanner => '저장 공간을 읽을 수 없습니다. 이전 수치를 표시하고 있습니다.';

  @override
  String get storageErrorTitle => '저장 공간을 읽을 수 없음';

  @override
  String get storageErrorBody => '휴대전화 저장 공간을 읽는 중 문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get retryButton => '다시 시도';

  @override
  String get loadingLabel => '로드 중';

  @override
  String get scanTitle => '스캔 중';

  @override
  String get scanPreparing => '준비 중';

  @override
  String get scanStageIndexing => '라이브러리 색인 중';

  @override
  String get scanStageQuickHash => '내용 비교 중';

  @override
  String get scanStageFullHash => '동일한 사진 확인 중';

  @override
  String get scanStageBurst => '연속 촬영 사진 찾는 중';

  @override
  String get scanStageAnalyze => '사진을 하나씩 분석 중';

  @override
  String get scanStageCompare => '전체 라이브러리 비교 중';

  @override
  String get scanBackgroundNotify => '이 화면을 나가도 됩니다. 스캔은 계속되며 알림에 표시됩니다.';

  @override
  String get scanBackground => '이 화면을 나가도 됩니다. 스캔은 계속됩니다.';

  @override
  String get scanNotifyButton => '알림에 진행 상황 표시';

  @override
  String get scanCancelButton => '취소';

  @override
  String get scanNotificationTitle => '사진 스캔 중';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => '스캔 진행률';

  @override
  String get compressNotificationTitle => '사진 압축 중';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => '압축 진행률';

  @override
  String get compressCancelButton => '취소';

  @override
  String get scanErrorTitle => '스캔이 중단되었습니다';

  @override
  String get scanNoAccessBody => '사진 접근 권한이 해제되었습니다. 삭제된 항목은 없습니다.';

  @override
  String get scanFailedBody => '스캔 중 오류가 발생했습니다. 삭제된 항목은 없습니다.';

  @override
  String get scanGrantAccessButton => '권한 다시 허용';

  @override
  String get scanProgressLabel => '스캔 진행률';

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
  String get onboardingTitle => '휴대폰이 가득 찬 이유 확인하기';

  @override
  String get onboardingPermissionTitle => '사진 및 동영상 접근 권한이 필요합니다';

  @override
  String get onboardingPermissionBody => '용량을 측정하고 중복 사진을 찾는 데 사용합니다.';

  @override
  String get onboardingPrivacyTitle => '사진은 휴대전화 밖으로 나가지 않습니다';

  @override
  String get onboardingPrivacyBody => '모든 분석은 휴대전화에서 실행됩니다.';

  @override
  String get onboardingControlTitle => '삭제할 항목은 직접 결정합니다';

  @override
  String get onboardingControlBody => '확인하기 전에는 아무것도 삭제되지 않습니다.';

  @override
  String get onboardingAnalyticsTitle => '익명 데이터 보내기';

  @override
  String get onboardingAnalyticsBody => '사용 횟수와 오류만 보내며 파일 이름이나 사진은 포함되지 않습니다.';

  @override
  String get onboardingPolicyLink => '개인정보 처리방침';

  @override
  String get onboardingLater => '나중에';

  @override
  String get onboardingAllow => '사진 및 동영상 접근 허용';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '중복 사진 그룹 $count개 · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => '마지막 스캔 결과';

  @override
  String suggestionTrashTitle(String size) {
    return '휴지통에 $size 남아 있음';
  }

  @override
  String get suggestionTrashBody => '완전히 삭제하기 전까지 공간을 차지합니다';

  @override
  String get neverScannedTitle => '아직 스캔하지 않음';

  @override
  String get neverScannedBody =>
      '스캔하여 중복 사진과 연속 촬영 사진을 찾아보세요. 사진은 기기를 벗어나지 않습니다.';

  @override
  String get noDuplicatesTitle => '중복 항목이 없습니다';

  @override
  String get noDuplicatesBody => '마지막 스캔에서 중복 사진이나 연속 촬영 사진을 찾지 못했습니다.';

  @override
  String get limitedAccessBanner => '일부 사진만 허용했습니다. 수치와 스캔 결과가 완전하지 않습니다.';

  @override
  String get limitedAccessAllowAll => '모두 허용';

  @override
  String get resultsTitle => '스캔 결과';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '그룹 $count개에서 확보할 수 있음',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '읽을 수 없는 항목 $count개 건너뜀',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 확인함',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => '그룹 필터';

  @override
  String get filterAll => '전체';

  @override
  String get filterExact => '100% 동일';

  @override
  String get filterBurst => '연속 촬영';

  @override
  String get filterSimilar => '비슷한 사진';

  @override
  String groupTitleExact(String size) {
    return '100% 동일 · $size 확보';
  }

  @override
  String groupTitleBurst(String size) {
    return '연속 촬영 · $size 확보';
  }

  @override
  String groupTitleSimilar(String size) {
    return '비슷한 사진 · $size 확보';
  }

  @override
  String get groupSelectLabel => '유지할 사진을 제외하고 모두 선택';

  @override
  String get thumbKeep => '유지';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '사진 $position, 유지, 선택 안 됨',
      'selected': '사진 $position, 선택됨',
      'other': '사진 $position, 선택 안 됨',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 더 보기',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => '중복 사진을 찾지 못했습니다';

  @override
  String get resultsHomeButton => '홈으로 돌아가기';

  @override
  String get adLabel => '광고';

  @override
  String get resultsErrorBody => '스캔 결과를 읽을 수 없습니다. 삭제된 항목은 없습니다.';

  @override
  String get resultsRescanButton => '다시 스캔';

  @override
  String get resultsFilterEmptyExact => '100% 동일 그룹이 더 없습니다';

  @override
  String get resultsFilterEmptyBurst => '연속 촬영 그룹이 더 없습니다';

  @override
  String get resultsFilterEmptyBody => '다른 그룹은 그대로 있습니다.';

  @override
  String get resultsShowAll => '모두 보기';

  @override
  String get resultsSimilarButton => '라이브러리에서 비슷한 사진 찾기';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 선택됨',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro => '라이브러리에서 비슷한 사진 찾기 · Pro';

  @override
  String whatIfTrashNote(String size) {
    return '휴지통에서는 완전히 삭제하기 전까지 $size이(가) 계속 공간을 차지합니다.';
  }

  @override
  String get similarTitle => '비슷한 사진';

  @override
  String get whatIfTrashButton => '휴지통으로 이동 · 30일 안에 실행취소 가능';

  @override
  String similarSummary(String groups) {
    return '$groups. 아직 선택된 항목이 없습니다.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return '완전히 삭제 · 지금 $size 확보';
  }

  @override
  String get similarEmptyTitle => '비슷한 사진을 찾지 못했습니다';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 정리',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => '결과로 돌아가기';

  @override
  String get whatIfBarLabel => '선택한 항목';

  @override
  String get whatIfClose => '닫기';

  @override
  String get homeNoAccessTitle => '사진 접근 권한이 없습니다';

  @override
  String get homeNoAccessBody => '중복 사진을 찾으려면 권한을 허용하세요. 사진은 기기 밖으로 나가지 않습니다.';

  @override
  String get homeNoAccessButton => '권한 허용';

  @override
  String get audioNotGrantedNote => '오디오 권한이 없어 이 부분은 “앱, 시스템 및 기타”에 포함됩니다.';

  @override
  String get viewProgressButton => '진행 상황 보기';

  @override
  String otherSheetTitle(String size) {
    return '앱, 시스템 및 기타 · $size';
  }

  @override
  String get otherSheetIntro => '사용 중인 공간에서 사진, 동영상, 오디오를 뺀 나머지입니다. 포함 항목:';

  @override
  String get otherSheetApps => '앱과 앱 데이터';

  @override
  String get otherSheetSystem => '운영체제';

  @override
  String get otherSheetFiles => '문서 및 기타 파일';

  @override
  String get otherSheetNoListing => 'KeepSift는 이 부분의 목록을 보기 위한 권한을 요청하지 않습니다.';

  @override
  String get otherSheetLimitedWarning =>
      '이 부분에는 앱이 볼 수 있도록 허용되지 않은 사진과 오디오가 아직 포함되어 있습니다.';

  @override
  String get otherSheetPhotosWarning =>
      '이 부분에는 앱이 볼 수 있도록 허용되지 않은 사진과 동영상이 아직 포함되어 있습니다.';

  @override
  String get otherSheetAudioWarning =>
      '이 부분에는 앱이 볼 수 있도록 허용되지 않은 오디오가 아직 포함되어 있습니다.';

  @override
  String get otherSheetGotIt => '확인';

  @override
  String compareTitle(int position, int total) {
    return '비교 · $position / $total';
  }

  @override
  String get compareTitleSingle => '사진';

  @override
  String get comparePrevious => '이전 사진';

  @override
  String get compareNext => '다음 사진';

  @override
  String get compareErrorTitle => '사진을 열 수 없습니다';

  @override
  String get compareErrorBody => '파일이 삭제되었거나 손상되었을 수 있습니다.';

  @override
  String get compareBack => '뒤로';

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
      other: '사진 $count장',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => '사진 그룹';

  @override
  String get groupKeepThis => '이 사진 유지';

  @override
  String groupSelectPhoto(int position) {
    return '사진 $position 선택';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': '사진 $position 보기, 유지',
      'other': '사진 $position 보기',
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
  String get groupEmptyTitle => '이 그룹이 더는 없습니다';

  @override
  String get groupEmptyBody => '사진이 다른 곳에서 삭제되었거나 변경되었습니다.';

  @override
  String get groupEmptyButton => '결과로 돌아가기';

  @override
  String get groupErrorTitle => '이 그룹을 읽을 수 없습니다';

  @override
  String get groupErrorBody => '삭제된 항목은 없습니다.';

  @override
  String get compareKeepLower => '아래 사진을 대신 유지';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 휴지통으로 이동함',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody => '휴지통을 비우거나 최대 30일이 지나기 전까지는 여유 공간이 늘지 않습니다.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done개 이동, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left개 남음',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 이동하지 못해 원래 위치에 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => '바로 확보됨';

  @override
  String get cleanupHeldInTrash => '휴지통에 보관 중';

  @override
  String get cleanupEmptyTrashButton => '휴지통 비우기';

  @override
  String get cleanupUndoButton => '실행취소';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 다시 시도',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => '완료';

  @override
  String get cleanupTrashing => '휴지통으로 이동하는 중';

  @override
  String get cleanupTrashFailed => '휴지통으로 이동한 항목이 없습니다. 다시 시도하세요.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 완전히 삭제함',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$total 중 $free 남음.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done개 삭제, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left개 남음',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 삭제하지 못해 원래 위치에 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => '삭제하는 중';

  @override
  String get cleanupDeleteFailed => '삭제하는 중에 문제가 발생했습니다. 다시 스캔하여 목록을 업데이트하세요.';

  @override
  String get cleanupRestoring => '복원하는 중';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 복원함',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done개 복원, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left개는 휴지통에 남음',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed => '복원하지 못했습니다. 항목이 아직 휴지통에 있습니다.';

  @override
  String get trashHeldNote => '휴지통에 있으며 아직 공간을 차지합니다. 시스템이 최대 30일 후 완전히 삭제합니다.';

  @override
  String get historyTitle => '정리 기록';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days일 남음',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => '사진';

  @override
  String get trashItemVideo => '동영상';

  @override
  String get trashEmptyTitle => '휴지통이 비어 있음';

  @override
  String get trashEmptyBody => '여기로 이동한 항목은 30일 동안 복원할 수 있습니다.';

  @override
  String get trashErrorTitle => '휴지통을 읽지 못함';

  @override
  String get trashErrorBody => '변경된 내용이 없습니다.';

  @override
  String get trashNoAccessTitle => '사진 및 동영상 접근이 꺼져 있음';

  @override
  String get trashNoAccessBody => '접근을 허용하면 휴지통에 있는 항목과 차지하는 공간을 볼 수 있습니다.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => '크기순, 큰 것부터 정렬됩니다.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return '$name 선택';
  }

  @override
  String get categoryEmptyPhotosTitle => '아직 사진이 없습니다';

  @override
  String get categoryEmptyPhotosBody => '이 휴대전화의 사진이 여기에 표시됩니다.';

  @override
  String get categoryEmptyVideosTitle => '아직 동영상이 없습니다';

  @override
  String get categoryEmptyVideosBody => '이 휴대전화의 동영상이 여기에 표시됩니다.';

  @override
  String get categoryErrorTitle => '목록을 읽을 수 없습니다';

  @override
  String get categoryErrorBody => '잠시 후 다시 시도하세요.';

  @override
  String get categoryMoreFailed => '더 불러오지 못했습니다';

  @override
  String get categoryOpenFailed => '이 파일을 열 수 있는 앱이 없습니다.';

  @override
  String get categoryNoAccessBody => '접근을 허용하면 사진과 동영상을 크기순으로 볼 수 있습니다.';

  @override
  String get categoryAudioNoAccessTitle => '오디오 접근이 꺼져 있음';

  @override
  String get categoryAudioNoAccessBody => '이 목록에만 사용됩니다. 앱의 다른 기능은 그대로 작동합니다.';

  @override
  String get categoryEmptyAudioTitle => '아직 오디오 파일이 없습니다';

  @override
  String get categoryEmptyAudioBody => '이 휴대전화의 오디오 파일이 여기에 표시됩니다.';

  @override
  String get categoryItemAudio => '오디오 파일';

  @override
  String get trashSelectAll => '모두 선택';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개 선택됨',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => '선택한 항목';

  @override
  String get trashRestoreButton => '복원';

  @override
  String get trashActionsButton => '삭제 또는 복원';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 완전히 삭제함',
    );
    return '$_temp0 · $size 확보';
  }

  @override
  String get trashDeleteFailed => '삭제하지 못했습니다. 목록을 다시 불러왔습니다.';

  @override
  String get historyFreedNote => '완전히 삭제해 확보한 공간입니다. 휴지통으로 이동한 항목은 포함되지 않습니다.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · $size 확보';
  }

  @override
  String get historyEmptyTitle => '아직 정리한 기록이 없음';

  @override
  String get historyEmptyBody => '삭제하거나 복원할 때마다 여기에 기록됩니다.';

  @override
  String get historyErrorTitle => '기록을 읽지 못함';

  @override
  String get historyErrorBody => '사진에는 영향이 없습니다.';

  @override
  String get settingsPolicyOffline => '네트워크에 연결되지 않아 개인정보 처리방침을 열 수 없습니다.';

  @override
  String get settingsAdChoices => '광고 개인정보 보호 선택사항';

  @override
  String get settingsAdChoicesOffline =>
      '네트워크에 연결되지 않아 광고 개인정보 보호 선택사항을 열 수 없습니다.';

  @override
  String get languageTitle => '언어';

  @override
  String get languageSystem => '시스템 기본값';

  @override
  String get translationReportTitle => '번역 오류 신고';

  @override
  String get translationReportSubject => 'KeepSift 번역 오류';

  @override
  String translationReportBody(String language, String version) {
    return '화면:\n\n잘못된 문구:\n\n더 나은 문구:\n\n---\n앱 언어: $language\n앱 버전: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => '한 번 결제, 구독 없음.';

  @override
  String get proColFeature => '기능';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => '포함';

  @override
  String get proFeatureAnalysis => '저장공간 분석, What-if, 이유';

  @override
  String get proFeatureDuplicates => '중복 사진 및 연속 촬영 사진';

  @override
  String get proFeatureSimilar => '전체 라이브러리의 비슷한 사진';

  @override
  String get proFeatureAds => '광고';

  @override
  String get proNotIncluded => '포함되지 않음';

  @override
  String get proAdsFree => '있음';

  @override
  String get proAdsPro => '없음';

  @override
  String proBuyButton(String price) {
    return '한 번 구매 · $price';
  }

  @override
  String get proPriceLoading => '가격을 가져오는 중…';

  @override
  String get proPriceError => '가격을 가져오지 못했습니다. 네트워크 연결을 확인하세요.';

  @override
  String get proPending => '결제 대기 중입니다. Google Play에서 확인되면 Pro가 활성화됩니다.';

  @override
  String get proNotFound => '이 계정에서 구매 내역을 찾지 못했습니다.';

  @override
  String get proRestoreFailed => 'Google Play에 연결하지 못했습니다. 다시 시도하세요.';

  @override
  String get proBuyFailed => '구매를 완료하지 못했습니다. 다시 시도하세요.';

  @override
  String get proSuccessTitle => 'KeepSift Pro가 활성화되었습니다';

  @override
  String get proSuccessBody => '광고가 꺼졌습니다.';

  @override
  String get proContinue => '계속';

  @override
  String get proRestoreButton => '구매 복원';

  @override
  String get proClose => '닫기';

  @override
  String get settingsProSubtitle => '광고 없음, 한 번만 결제';

  @override
  String get settingsProOwned => '활성화됨. 광고 없음.';

  @override
  String get settingsProPending => 'Google Play 확인 대기 중';

  @override
  String get proRestoredSnack => 'Pro를 복원했습니다';

  @override
  String get settingsSensitivityTitle => '비슷한 사진 민감도';

  @override
  String get settingsSensitivityBody => '엄격할수록 오류가 줄어듭니다.';

  @override
  String get settingsSensitivityLabel => '민감도';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => '사진 압축';

  @override
  String get compressLevelLabel => '압축 수준';

  @override
  String get compressLevelSafe => '안전';

  @override
  String get compressLevelBalanced => '균형';

  @override
  String get compressLevelMax => '최대';

  @override
  String get compressDescSafe => '각 사진의 해상도, 날짜, 세부 정보를 유지합니다.';

  @override
  String get compressDescBalanced => '크기를 적당히 줄이고 각 사진의 날짜와 세부 정보를 유지합니다.';

  @override
  String get compressDescMax =>
      '가장 작은 파일을 만들고 각 사진의 날짜와 세부 정보를 유지합니다. 미세한 디테일은 부드러워질 수 있습니다.';

  @override
  String get compressFilterLabel => '압축 상태';

  @override
  String get compressFilterNot => '압축 안 됨';

  @override
  String get compressFilterDone => '압축됨';

  @override
  String get compressDoneNote => '압축된 원본과 그 사본을 포함합니다. 다시 압축할 수 없습니다.';

  @override
  String get compressBadge => '압축됨';

  @override
  String compressPhotoDone(int position) {
    return '사진 $position, 압축됨';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → 약 $after';
  }

  @override
  String get compressKept => '원본 사진은 그대로 유지됩니다.';

  @override
  String get compressPick => '사진을 선택하면 예상치가 표시됩니다.';

  @override
  String get compressEstimating => '예상치를 위해 사진 몇 장을 압축하는 중…';

  @override
  String get compressEstimateFailed => '절약 용량을 예상하지 못했습니다.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 압축',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning => '스캔 중입니다. 끝난 뒤에 압축할 수 있습니다.';

  @override
  String get compressNoLocation =>
      '사진의 위치 정보 읽기가 허용되지 않아 압축된 사본에는 촬영 위치가 남지 않습니다.';

  @override
  String get compressAllow => '허용';

  @override
  String get compressEmptyTitle => '압축할 사진이 없습니다';

  @override
  String get compressEmptyBody => '사진이 이미 작거나 접근이 허용되지 않았습니다.';

  @override
  String get compressAllDoneTitle => '압축할 사진이 남아 있지 않습니다';

  @override
  String get compressAllDoneBody => '압축된 사진은 ‘압축됨’에 있습니다.';

  @override
  String get compressViewDone => '압축된 사진 보기';

  @override
  String get compressErrorTitle => '사진을 읽을 수 없습니다';

  @override
  String get compressErrorBody => '만들어지거나 삭제된 파일이 없습니다.';

  @override
  String get compressBusy => '스캔 중입니다. 끝난 뒤에 다시 시도하세요.';

  @override
  String get compressStartFailed => '압축을 시작하지 못했습니다. 다시 시도하세요.';

  @override
  String get compressRunTitle => '압축 중';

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
  String get compressPreparing => '준비 중';

  @override
  String get compressProgressLabel => '압축 진행률';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '압축된 사본 $count개 생성됨',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Pictures/KeepSift에 저장되었습니다.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '사진 $done장 압축, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped장 건너뜀',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장을 읽을 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장은 이미 충분히 작아 압축해도 더 줄지 않습니다.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 후 중지됨',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사진 $count장 후 공간 부족',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '생성된 사본 $count개는 그대로 유지됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      '원본을 휴지통으로 이동한 다음 완전히 삭제하면 공간이 늘어납니다.';

  @override
  String get compressResultNoAccess => '사진 접근 권한이 해제되었습니다.';

  @override
  String get compressResultFailed => '압축 중 문제가 발생했습니다.';

  @override
  String get compressResultOriginals => '원본, 변경 없음';

  @override
  String get compressResultCopies => '새 사본';

  @override
  String compressResultExtra(String size) {
    return '현재 사용 공간이 $size 늘었습니다. 원본을 완전히 삭제해야 사용 공간이 줄어듭니다.';
  }

  @override
  String get compressTrashOriginalsButton => '원본을 휴지통으로 이동';

  @override
  String get compressKeepOriginalsButton => '원본 유지';

  @override
  String get compressCopiesGone => '압축된 사본이 없거나 변경되어 원본은 그대로 둡니다.';

  @override
  String get compressNoSpaceTitle => '사본을 저장할 공간이 부족합니다';

  @override
  String get compressNoSpaceBody => '원본 사진은 그대로 유지됩니다. 공간을 확보한 후 다시 시도하세요.';

  @override
  String get compressFailedTitle => '사진을 압축하지 못했습니다';

  @override
  String get compressFailedBody => '원본 사진은 그대로 유지됩니다. 사본이 생성되지 않았습니다.';

  @override
  String get compressNoAccessBody => '사진 접근 권한이 해제되었습니다. 원본 사진은 그대로 유지됩니다.';

  @override
  String get compressAllSmallTitle => '사진이 이미 충분히 작습니다';

  @override
  String get compressAllSmallBody =>
      '압축해도 공간이 줄지 않아 사본을 만들지 않았습니다. 원본 사진은 그대로 유지됩니다.';

  @override
  String get homeToolsTitle => '도구';

  @override
  String get proFeatureCompress => '사진을 압축해 공간 절약';
}
