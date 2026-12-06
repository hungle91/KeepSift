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
  String get reasonKeepFavorite => '남길 사진은 즐겨찾기 사진입니다.';

  @override
  String reasonKeepOriginal(String bucket) {
    return '남길 사진은 $bucket의 원본입니다.';
  }

  @override
  String get reasonKeepHighestResolution => '남길 사진의 해상도가 가장 높습니다.';

  @override
  String reasonKeepSharpest(String size) {
    return '남길 사진이 가장 선명합니다($size).';
  }

  @override
  String reasonKeepLargest(String size) {
    return '남길 사진이 가장 큽니다($size).';
  }

  @override
  String get reasonKeepEarliest => '남길 사진은 가장 오래된 사본입니다.';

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
}
