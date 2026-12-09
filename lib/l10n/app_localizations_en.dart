// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'KeepSift';

  @override
  String get scanButton => 'Scan';

  @override
  String get navHome => 'Home';

  @override
  String get navTrash => 'Trash';

  @override
  String get navSettings => 'Settings';

  @override
  String get reasonGroupExact => 'Identical down to the byte.';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count similar photos.',
      one: '$count similar photo.',
    );
    return '$_temp0';
  }

  @override
  String get reasonKeepFavorite => 'The kept photo is a favorite.';

  @override
  String reasonKeepOriginal(String bucket) {
    return 'The kept photo is the original in $bucket.';
  }

  @override
  String get reasonKeepHighestResolution =>
      'The kept photo has the highest resolution.';

  @override
  String reasonKeepSharpest(String size) {
    return 'The kept photo is the sharpest, $size.';
  }

  @override
  String reasonKeepLargest(String size) {
    return 'The kept photo is the largest, $size.';
  }

  @override
  String get reasonKeepEarliest => 'The kept photo is the oldest copy.';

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
      count,
      locale: localeName,
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '$seconds second',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos taken within ',
      one: '$count photo taken within ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: '$hours hour',
    );
    return '$_temp0$_temp1.';
  }

  @override
  String storageFree(String size) {
    return '$size free';
  }

  @override
  String storageUsed(String used, String total) {
    return '$used used of $total';
  }

  @override
  String get categoryImages => 'Photos';

  @override
  String get categoryVideos => 'Videos';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryOther => 'Apps, system and other';

  @override
  String get categoryNoPermission => 'Not allowed';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return 'Photos $images, videos $videos, audio $audio, other $other, free $free';
  }

  @override
  String get rulerAudioNotMeasured => 'not measured';

  @override
  String get storageErrorBanner =>
      'Cannot read device storage. Showing the last numbers.';

  @override
  String get storageErrorTitle => 'Cannot read storage';

  @override
  String get storageErrorBody =>
      'Something went wrong while reading the phone storage. Try again.';

  @override
  String get retryButton => 'Try again';

  @override
  String get loadingLabel => 'Loading';

  @override
  String get scanTitle => 'Scanning';

  @override
  String get scanPreparing => 'Getting ready';

  @override
  String get scanStageIndexing => 'Indexing your library';

  @override
  String get scanStageQuickHash => 'Comparing content';

  @override
  String get scanStageFullHash => 'Confirming identical photos';

  @override
  String get scanStageBurst => 'Finding burst shots';

  @override
  String get scanStageAnalyze => 'Analyzing each photo';

  @override
  String get scanStageCompare => 'Comparing the whole library';

  @override
  String get scanBackgroundNotify =>
      'You can leave this screen. The scan keeps running and shows in a notification.';

  @override
  String get scanBackground =>
      'You can leave this screen. The scan keeps running.';

  @override
  String get scanNotifyButton => 'Show progress in a notification';

  @override
  String get scanCancelButton => 'Cancel';

  @override
  String get scanNotificationTitle => 'Scanning photos';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '$stage · $done / $total';
  }

  @override
  String get scanNotificationChannel => 'Scan progress';

  @override
  String get compressNotificationTitle => 'Compressing photos';

  @override
  String compressNotificationProgress(String done, String total) {
    return '$done / $total';
  }

  @override
  String get compressNotificationChannel => 'Compression progress';

  @override
  String get compressCancelButton => 'Cancel';

  @override
  String get scanErrorTitle => 'Scan stopped';

  @override
  String get scanNoAccessBody =>
      'Photo access was removed. Nothing was deleted.';

  @override
  String get scanFailedBody =>
      'Something went wrong during the scan. Nothing was deleted.';

  @override
  String get scanGrantAccessButton => 'Allow access again';

  @override
  String get scanProgressLabel => 'Scan progress';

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
  String get onboardingTitle => 'See why your phone is full';

  @override
  String get onboardingPermissionTitle => 'Needs access to photos and videos';

  @override
  String get onboardingPermissionBody =>
      'To measure space and find duplicates.';

  @override
  String get onboardingPrivacyTitle => 'Photos never leave your phone';

  @override
  String get onboardingPrivacyBody => 'All analysis runs on the phone.';

  @override
  String get onboardingControlTitle => 'You decide what to delete';

  @override
  String get onboardingControlBody => 'Nothing is deleted until you confirm.';

  @override
  String get onboardingAnalyticsTitle => 'Send anonymous data';

  @override
  String get onboardingAnalyticsBody =>
      'Usage counts and errors, no file names or photos.';

  @override
  String get onboardingPolicyLink => 'Privacy policy';

  @override
  String get onboardingLater => 'Later';

  @override
  String get onboardingAllow => 'Allow access to photos and videos';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duplicate photo groups · $size',
      one: '$count duplicate photo group · $size',
    );
    return '$_temp0';
  }

  @override
  String get suggestionDuplicatesBody => 'From the last scan';

  @override
  String suggestionTrashTitle(String size) {
    return 'Trash holds $size';
  }

  @override
  String get suggestionTrashBody =>
      'Still takes up space until you delete it for good';

  @override
  String get neverScannedTitle => 'Not scanned yet';

  @override
  String get neverScannedBody =>
      'Scan to find duplicate and burst photos. Photos never leave your device.';

  @override
  String get noDuplicatesTitle => 'No duplicates found';

  @override
  String get noDuplicatesBody =>
      'The last scan found no duplicate or burst photos.';

  @override
  String get limitedAccessBanner =>
      'You only allowed some photos. Figures and scan results are incomplete.';

  @override
  String get limitedAccessAllowAll => 'Allow all';

  @override
  String get resultsTitle => 'Scan results';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'can be freed from $count groups',
      one: 'can be freed from $count group',
    );
    return '$_temp0';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unreadable items skipped',
      one: '$count unreadable item skipped',
    );
    return '$_temp0';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Looked at $count photos',
      one: 'Looked at $count photo',
    );
    return '$_temp0';
  }

  @override
  String resultsJoin(String first, String second) {
    return '$first · $second';
  }

  @override
  String get filterLabel => 'Filter groups';

  @override
  String get filterAll => 'All';

  @override
  String get filterExact => '100% identical';

  @override
  String get filterBurst => 'Burst';

  @override
  String get filterSimilar => 'Similar';

  @override
  String groupTitleExact(String size) {
    return '100% identical · frees $size';
  }

  @override
  String groupTitleBurst(String size) {
    return 'Burst · frees $size';
  }

  @override
  String groupTitleSimilar(String size) {
    return 'Similar · frees $size';
  }

  @override
  String get groupSelectLabel => 'Select all photos except the kept one';

  @override
  String get thumbKeep => 'Keep';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Photo $position, kept, not selected',
      'selected': 'Photo $position, selected',
      'other': 'Photo $position, not selected',
    });
    return '$_temp0';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $count more photos',
      one: 'Show $count more photo',
    );
    return '$_temp0';
  }

  @override
  String get resultsEmptyTitle => 'No duplicate photos found';

  @override
  String get resultsHomeButton => 'Back to Home';

  @override
  String get adLabel => 'Ad';

  @override
  String get resultsErrorBody =>
      'Could not read the scan result. Nothing was deleted.';

  @override
  String get resultsRescanButton => 'Scan again';

  @override
  String get resultsFilterEmptyExact => 'No identical groups left';

  @override
  String get resultsFilterEmptyBurst => 'No burst groups left';

  @override
  String get resultsFilterEmptyBody => 'The other groups are still there.';

  @override
  String get resultsShowAll => 'Show all';

  @override
  String get resultsSimilarButton => 'Find similar photos in your library';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items selected',
      one: '$count item selected',
    );
    return '$_temp0 · $size';
  }

  @override
  String get resultsSimilarButtonPro =>
      'Find similar photos in your library · Pro';

  @override
  String whatIfTrashNote(String size) {
    return 'In the trash, $size still takes up space until you delete it for good.';
  }

  @override
  String get similarTitle => 'Similar photos';

  @override
  String get whatIfTrashButton => 'Move to trash · undo within 30 days';

  @override
  String similarSummary(String groups) {
    return '$groups. Nothing is selected yet.';
  }

  @override
  String whatIfDeleteButton(String size) {
    return 'Delete for good · free $size now';
  }

  @override
  String get similarEmptyTitle => 'No similar photos found';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Clean up $count items',
      one: 'Clean up $count item',
    );
    return '$_temp0';
  }

  @override
  String get similarBackButton => 'Back to results';

  @override
  String get whatIfBarLabel => 'Selected items';

  @override
  String get whatIfClose => 'Close';

  @override
  String get homeNoAccessTitle => 'No access to photos';

  @override
  String get homeNoAccessBody =>
      'Allow access to find duplicates. Photos never leave your phone.';

  @override
  String get homeNoAccessButton => 'Allow access';

  @override
  String get audioNotGrantedNote =>
      'Audio access is not allowed, so this part is counted in “Apps, system and other”.';

  @override
  String get viewProgressButton => 'View progress';

  @override
  String otherSheetTitle(String size) {
    return 'Apps, system and other · $size';
  }

  @override
  String get otherSheetIntro =>
      'This is the rest of used space after photos, videos and audio are taken out. It includes:';

  @override
  String get otherSheetApps => 'Apps and their data';

  @override
  String get otherSheetSystem => 'The operating system';

  @override
  String get otherSheetFiles => 'Documents and other files';

  @override
  String get otherSheetNoListing =>
      'KeepSift does not ask for permission to list this part.';

  @override
  String get otherSheetLimitedWarning =>
      'It still includes photos and audio the app is not allowed to see.';

  @override
  String get otherSheetPhotosWarning =>
      'It still includes photos and videos the app is not allowed to see.';

  @override
  String get otherSheetAudioWarning =>
      'It still includes audio the app is not allowed to see.';

  @override
  String get otherSheetGotIt => 'Got it';

  @override
  String compareTitle(int position, int total) {
    return 'Compare · $position / $total';
  }

  @override
  String get compareTitleSingle => 'Photo';

  @override
  String get comparePrevious => 'Previous photo';

  @override
  String get compareNext => 'Next photo';

  @override
  String get compareErrorTitle => 'Can’t open the photo';

  @override
  String get compareErrorBody => 'The file may have been deleted or damaged.';

  @override
  String get compareBack => 'Back';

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
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String get groupFallbackTitle => 'Photo group';

  @override
  String get groupKeepThis => 'Keep this photo';

  @override
  String groupSelectPhoto(int position) {
    return 'Select photo $position';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'View photo $position, kept',
      'other': 'View photo $position',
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
  String get groupEmptyTitle => 'This group is gone';

  @override
  String get groupEmptyBody => 'The photos were deleted or changed elsewhere.';

  @override
  String get groupEmptyButton => 'Back to results';

  @override
  String get groupErrorTitle => 'Can’t read this group';

  @override
  String get groupErrorBody => 'Nothing was deleted.';

  @override
  String get compareKeepLower => 'Keep the lower photo instead';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moved $count items to the trash',
      one: 'Moved $count item to the trash',
    );
    return '$_temp0';
  }

  @override
  String get cleanupTrashedBody =>
      'No space is freed until you empty the trash, or after 30 days at most.';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Moved $done items, ',
      one: 'Moved $done item, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left left',
      one: '$left left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be moved and are still where they were.',
      one: '$count item could not be moved and is still where it was.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupFreedNow => 'Freed now';

  @override
  String get cleanupHeldInTrash => 'Held in the trash';

  @override
  String get cleanupEmptyTrashButton => 'Empty the trash';

  @override
  String get cleanupUndoButton => 'Undo';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retry $count items',
      one: 'Retry $count item',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDoneButton => 'Done';

  @override
  String get cleanupTrashing => 'Moving to the trash';

  @override
  String get cleanupTrashFailed => 'Nothing was moved to the trash. Try again.';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count items permanently',
      one: 'Deleted $count item permanently',
    );
    return '$_temp0';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '$free free of $total.';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Deleted $done items, ',
      one: 'Deleted $done item, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left left',
      one: '$left left',
    );
    return '$_temp0$_temp1';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be deleted and are still where they were.',
      one: '$count item could not be deleted and is still where it was.',
    );
    return '$_temp0';
  }

  @override
  String get cleanupDeleting => 'Deleting';

  @override
  String get cleanupDeleteFailed =>
      'Something went wrong while deleting. Scan again to update the list.';

  @override
  String get cleanupRestoring => 'Restoring';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restored $count items',
      one: 'Restored $count item',
    );
    return '$_temp0';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Restored $done items, ',
      one: 'Restored $done item, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left still in the trash',
      one: '$left still in the trash',
    );
    return '$_temp0$_temp1';
  }

  @override
  String get cleanupRestoreFailed =>
      'Couldn\'t restore. The items are still in the trash.';

  @override
  String get trashHeldNote =>
      'held in the trash, still taking up space. The system deletes it permanently after 30 days at most.';

  @override
  String get historyTitle => 'Cleanup history';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '$days day left',
    );
    return '$size · $_temp0';
  }

  @override
  String get trashItemPhoto => 'Photo';

  @override
  String get trashItemVideo => 'Video';

  @override
  String get trashEmptyTitle => 'The trash is empty';

  @override
  String get trashEmptyBody =>
      'Items you move here can be restored for 30 days.';

  @override
  String get trashErrorTitle => 'Couldn’t read the trash';

  @override
  String get trashErrorBody => 'Nothing has changed.';

  @override
  String get trashNoAccessTitle => 'Photo and video access is off';

  @override
  String get trashNoAccessBody =>
      'Allow access to see what is in the trash and how much space it holds.';

  @override
  String categoryTitle(String name, String size) {
    return '$name · $size';
  }

  @override
  String get categorySortNote => 'Sorted by size, largest first.';

  @override
  String categoryItemDetails(String size, String date) {
    return '$size · $date';
  }

  @override
  String categorySelectItem(String name) {
    return 'Select $name';
  }

  @override
  String get categoryEmptyPhotosTitle => 'No photos yet';

  @override
  String get categoryEmptyPhotosBody =>
      'Photos on this phone will show up here.';

  @override
  String get categoryEmptyVideosTitle => 'No videos yet';

  @override
  String get categoryEmptyVideosBody =>
      'Videos on this phone will show up here.';

  @override
  String get categoryErrorTitle => 'Couldn’t read the list';

  @override
  String get categoryErrorBody => 'Try again in a moment.';

  @override
  String get categoryMoreFailed => 'Couldn’t load more';

  @override
  String get categoryOpenFailed => 'No app can open this file.';

  @override
  String get categoryNoAccessBody =>
      'Allow access to list your photos and videos by size.';

  @override
  String get categoryAudioNoAccessTitle => 'Audio access is off';

  @override
  String get categoryAudioNoAccessBody =>
      'Used only for this list. The rest of the app works as usual.';

  @override
  String get categoryEmptyAudioTitle => 'No audio files yet';

  @override
  String get categoryEmptyAudioBody =>
      'Audio files on this phone will show up here.';

  @override
  String get categoryItemAudio => 'Audio file';

  @override
  String get trashSelectAll => 'Select all';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items selected',
      one: '$count item selected',
    );
    return '$_temp0 · $size';
  }

  @override
  String get trashBarLabel => 'Selected items';

  @override
  String get trashRestoreButton => 'Restore';

  @override
  String get trashActionsButton => 'Delete or restore';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count items permanently',
      one: 'Deleted $count item permanently',
    );
    return '$_temp0 · freed $size';
  }

  @override
  String get trashDeleteFailed =>
      'Couldn\'t delete. The list has been read again.';

  @override
  String get historyFreedNote =>
      'freed by deleting for good. Moving to the trash is not counted.';

  @override
  String historyDetails(String date, String size) {
    return '$date · $size';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '$date · freed $size';
  }

  @override
  String get historyEmptyTitle => 'No cleanups yet';

  @override
  String get historyEmptyBody => 'Every delete or restore is recorded here.';

  @override
  String get historyErrorTitle => 'Couldn’t read the history';

  @override
  String get historyErrorBody => 'Your photos are not affected.';

  @override
  String get settingsPolicyOffline =>
      'No network, so the privacy policy can’t open yet.';

  @override
  String get settingsAdChoices => 'Ad privacy choices';

  @override
  String get settingsAdChoicesOffline =>
      'No network, so ad privacy choices can’t open yet.';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get translationReportTitle => 'Report a translation error';

  @override
  String get translationReportSubject => 'KeepSift translation error';

  @override
  String translationReportBody(String language, String version) {
    return 'Screen:\n\nText that is wrong:\n\nBetter text:\n\n---\nApp language: $language\nApp version: $version';
  }

  @override
  String get proTitle => 'KeepSift Pro';

  @override
  String get proTagline => 'One purchase, no subscription.';

  @override
  String get proColFeature => 'Feature';

  @override
  String get proColFree => 'Free';

  @override
  String get proColPro => 'Pro';

  @override
  String get proIncluded => 'Included';

  @override
  String get proFeatureAnalysis => 'Storage analysis, What-if, reasons';

  @override
  String get proFeatureDuplicates => 'Duplicate and burst photos';

  @override
  String get proFeatureSimilar => 'Similar photos across your library';

  @override
  String get proFeatureAds => 'Ads';

  @override
  String get proNotIncluded => 'Not included';

  @override
  String get proAdsFree => 'Yes';

  @override
  String get proAdsPro => 'No';

  @override
  String proBuyButton(String price) {
    return 'Buy once · $price';
  }

  @override
  String get proPriceLoading => 'Getting price…';

  @override
  String get proPriceError =>
      'Couldn’t get the price. Check your network connection.';

  @override
  String get proPending =>
      'Purchase pending. Pro unlocks when Google Play confirms.';

  @override
  String get proNotFound => 'No purchase found on this account.';

  @override
  String get proRestoreFailed => 'Couldn’t reach Google Play. Try again.';

  @override
  String get proBuyFailed => 'Couldn’t complete the purchase. Try again.';

  @override
  String get proSuccessTitle => 'KeepSift Pro is on';

  @override
  String get proSuccessBody => 'Ads are off.';

  @override
  String get proContinue => 'Continue';

  @override
  String get proRestoreButton => 'Restore purchase';

  @override
  String get proClose => 'Close';

  @override
  String get settingsProSubtitle => 'No ads, one-time purchase';

  @override
  String get settingsProOwned => 'Unlocked. No ads.';

  @override
  String get settingsProPending => 'Waiting for Google Play to confirm';

  @override
  String get proRestoredSnack => 'Pro restored';

  @override
  String get settingsSensitivityTitle => 'Similar photo sensitivity';

  @override
  String get settingsSensitivityBody => 'Stricter means fewer mistakes.';

  @override
  String get settingsSensitivityLabel => 'Sensitivity';

  @override
  String get settingsSensitivityPro => 'Pro';

  @override
  String get compressTitle => 'Compress photos';

  @override
  String get compressLevelLabel => 'Compression level';

  @override
  String get compressLevelSafe => 'Safe';

  @override
  String get compressLevelBalanced => 'Balanced';

  @override
  String get compressLevelMax => 'Maximum';

  @override
  String get compressDescSafe =>
      'Keeps the full resolution, the date and the details of each photo.';

  @override
  String get compressDescBalanced =>
      'Reduces the size moderately and keeps the date and the details of each photo.';

  @override
  String get compressDescMax =>
      'Makes the smallest files and keeps the date and the details of each photo. Fine detail may soften.';

  @override
  String get compressFilterLabel => 'Compression status';

  @override
  String get compressFilterNot => 'Not compressed';

  @override
  String get compressFilterDone => 'Compressed';

  @override
  String get compressDoneNote =>
      'Includes compressed originals and their copies. They cannot be compressed again.';

  @override
  String get compressBadge => 'Compressed';

  @override
  String compressPhotoDone(int position) {
    return 'Photo $position, compressed';
  }

  @override
  String compressEstimate(String before, String after) {
    return '$before → about $after';
  }

  @override
  String get compressKept => 'Your original photos stay untouched.';

  @override
  String get compressPick => 'Pick photos to see the estimate.';

  @override
  String get compressEstimating => 'Compressing a few photos to estimate…';

  @override
  String get compressEstimateFailed => 'Could not estimate the savings.';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compress $count photos',
      one: 'Compress $count photo',
    );
    return '$_temp0';
  }

  @override
  String get compressScanning =>
      'A scan is running. You can compress when it ends.';

  @override
  String get compressNoLocation =>
      'Compressed copies will not keep where the photo was taken, because reading the location in photos is not allowed.';

  @override
  String get compressAllow => 'Allow';

  @override
  String get compressEmptyTitle => 'No photos to compress';

  @override
  String get compressEmptyBody =>
      'Your photos are already small, or access is not allowed.';

  @override
  String get compressAllDoneTitle => 'No photos left to compress';

  @override
  String get compressAllDoneBody => 'Compressed photos are under Compressed.';

  @override
  String get compressViewDone => 'View compressed photos';

  @override
  String get compressErrorTitle => 'Could not read your photos';

  @override
  String get compressErrorBody => 'No file was created or deleted.';

  @override
  String get compressBusy => 'A scan is running. Try again when it ends.';

  @override
  String get compressStartFailed => 'Could not start compressing. Try again.';

  @override
  String get compressRunTitle => 'Compressing';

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
  String get compressPreparing => 'Getting ready';

  @override
  String get compressProgressLabel => 'Compression progress';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Made $count compressed copies',
      one: 'Made $count compressed copy',
    );
    return '$_temp0';
  }

  @override
  String get compressResultSavedIn => 'Saved in Pictures/KeepSift.';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Compressed $done photos, ',
      one: 'Compressed $done photo, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped skipped',
      one: '$skipped skipped',
    );
    return '$_temp0$_temp1';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos could not be read.',
      one: '$count photo could not be read.',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count photos are already small enough; compressing saves nothing more.',
      one:
          '$count photo is already small enough; compressing saves nothing more.',
    );
    return '$_temp0';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Stopped after $count photos',
      one: 'Stopped after $count photo',
    );
    return '$_temp0';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Out of space after $count photos',
      one: 'Out of space after $count photo',
    );
    return '$_temp0';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count copies made are kept.',
      one: 'The copy made is kept.',
    );
    return '$_temp0';
  }

  @override
  String get compressResultNoSpaceHint =>
      'Move the originals to the trash, then delete them for good to make room.';

  @override
  String get compressResultNoAccess => 'Photo access was lost.';

  @override
  String get compressResultFailed => 'Something went wrong while compressing.';

  @override
  String get compressResultOriginals => 'Originals, untouched';

  @override
  String get compressResultCopies => 'New copies';

  @override
  String compressResultExtra(String size) {
    return 'Your phone now uses $size more. Space goes down only once the originals are deleted for good.';
  }

  @override
  String get compressTrashOriginalsButton => 'Move originals to trash';

  @override
  String get compressKeepOriginalsButton => 'Keep originals';

  @override
  String get compressCopiesGone =>
      'The compressed copies are gone or changed, so the originals stay.';

  @override
  String get compressNoSpaceTitle => 'Not enough space for the copies';

  @override
  String get compressNoSpaceBody =>
      'Your originals are untouched. Free up some space, then try again.';

  @override
  String get compressFailedTitle => 'Could not compress the photos';

  @override
  String get compressFailedBody =>
      'Your originals are untouched. No copy was made.';

  @override
  String get compressNoAccessBody =>
      'Photo access was lost. Your originals are untouched.';

  @override
  String get compressAllSmallTitle => 'Photos are already small enough';

  @override
  String get compressAllSmallBody =>
      'Compressing them would not save space, so no copy was made. Your originals are untouched.';

  @override
  String get homeToolsTitle => 'Tools';

  @override
  String get proFeatureCompress => 'Compress photos to save space';
}

/// The translations for English (`en_XA`).
class AppLocalizationsEnXa extends AppLocalizationsEn {
  AppLocalizationsEnXa() : super('en_XA');

  @override
  String get appTitle => '[ĶééþŠîƒţ~]';

  @override
  String get scanButton => '[Šçåñ]';

  @override
  String get navHome => '[Ĥöɱé]';

  @override
  String get navTrash => '[Ţŕåšĥ]';

  @override
  String get navSettings => '[Šéţţîñĝš~]';

  @override
  String get reasonGroupExact => '[Îðéñţîçåļ ðöŵñ ţö ţĥé ƀýţé.~~~~~~~~]';

  @override
  String reasonGroupSimilar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count šîɱîļåŕ þĥöţöš.',
      one: '$count šîɱîļåŕ þĥöţö.',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String get reasonKeepFavorite => '[Ţĥé ķéþţ þĥöţö îš å ƒåṽöŕîţé.~~~~~~~~~]';

  @override
  String reasonKeepOriginal(String bucket) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé öŕîĝîñåļ îñ $bucket.~~~~~~~~~~~]';
  }

  @override
  String get reasonKeepHighestResolution =>
      '[Ţĥé ķéþţ þĥöţö ĥåš ţĥé ĥîĝĥéšţ ŕéšöļûţîöñ.~~~~~~~~~~~~~]';

  @override
  String reasonKeepSharpest(String size) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé šĥåŕþéšţ, $size.~~~~~~~~~~]';
  }

  @override
  String reasonKeepLargest(String size) {
    return '[Ţĥé ķéþţ þĥöţö îš ţĥé ļåŕĝéšţ, $size.~~~~~~~~~~]';
  }

  @override
  String get reasonKeepEarliest =>
      '[Ţĥé ķéþţ þĥöţö îš ţĥé öļðéšţ çöþý.~~~~~~~~~~]';

  @override
  String sizeBytes(String value) {
    return '[$value Ɓ]';
  }

  @override
  String sizeKilobytes(String value) {
    return '[$value ķƁ]';
  }

  @override
  String sizeMegabytes(String value) {
    return '[$value ṀƁ]';
  }

  @override
  String sizeGigabytes(String value) {
    return '[$value ĜƁ]';
  }

  @override
  String reasonLine(String group, String keeper) {
    return '[$group $keeper]';
  }

  @override
  String reasonGroupBurstSeconds(int count, int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds šéçöñðš',
      one: '$seconds šéçöñð',
    );
    return '[$_temp0$_temp1.~~~~~~~~~]';
  }

  @override
  String reasonGroupBurstMinutes(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes ɱîñûţéš',
      one: '$minutes ɱîñûţé',
    );
    return '[$_temp0$_temp1.~~~~~~~~~]';
  }

  @override
  String reasonGroupBurstHours(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš ţåķéñ ŵîţĥîñ ',
      one: '$count þĥöţö ţåķéñ ŵîţĥîñ ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ĥöûŕš',
      one: '$hours ĥöûŕ',
    );
    return '[$_temp0$_temp1.~~~~~~~~]';
  }

  @override
  String storageFree(String size) {
    return '[$size ƒŕéé]';
  }

  @override
  String storageUsed(String used, String total) {
    return '[$used ûšéð öƒ $total~~]';
  }

  @override
  String get categoryImages => '[Þĥöţöš~]';

  @override
  String get categoryVideos => '[Ṽîðéöš~]';

  @override
  String get categoryAudio => '[Åûðîö]';

  @override
  String get categoryOther => '[Åþþš, šýšţéɱ åñð öţĥéŕ~~~~~~]';

  @override
  String get categoryNoPermission => '[Ñöţ åļļöŵéð~~]';

  @override
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  ) {
    return '[Þĥöţöš $images, ṽîðéöš $videos, åûðîö $audio, öţĥéŕ $other, ƒŕéé $free~~~~~~~~~~~~]';
  }

  @override
  String get rulerAudioNotMeasured => '[ñöţ ɱéåšûŕéð~~~]';

  @override
  String get storageErrorBanner =>
      '[Çåññöţ ŕéåð ðéṽîçé šţöŕåĝé. Šĥöŵîñĝ ţĥé ļåšţ ñûɱƀéŕš.~~~~~~~~~~~~~~~~~]';

  @override
  String get storageErrorTitle => '[Çåññöţ ŕéåð šţöŕåĝé~~~~~]';

  @override
  String get storageErrorBody =>
      '[Šöɱéţĥîñĝ ŵéñţ ŵŕöñĝ ŵĥîļé ŕéåðîñĝ ţĥé þĥöñé šţöŕåĝé. Ţŕý åĝåîñ.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get retryButton => '[Ţŕý åĝåîñ~~]';

  @override
  String get loadingLabel => '[Ļöåðîñĝ~]';

  @override
  String get scanTitle => '[Šçåññîñĝ~]';

  @override
  String get scanPreparing => '[Ĝéţţîñĝ ŕéåðý~~~]';

  @override
  String get scanStageIndexing => '[Îñðéẋîñĝ ýöûŕ ļîƀŕåŕý~~~~~~]';

  @override
  String get scanStageQuickHash => '[Çöɱþåŕîñĝ çöñţéñţ~~~~]';

  @override
  String get scanStageFullHash => '[Çöñƒîŕɱîñĝ îðéñţîçåļ þĥöţöš~~~~~~~~]';

  @override
  String get scanStageBurst => '[Ƒîñðîñĝ ƀûŕšţ šĥöţš~~~~~]';

  @override
  String get scanStageAnalyze => '[Åñåļýžîñĝ éåçĥ þĥöţö~~~~~]';

  @override
  String get scanStageCompare => '[Çöɱþåŕîñĝ ţĥé ŵĥöļé ļîƀŕåŕý~~~~~~~~]';

  @override
  String get scanBackgroundNotify =>
      '[Ýöû çåñ ļéåṽé ţĥîš šçŕééñ. Ţĥé šçåñ ķééþš ŕûññîñĝ åñð šĥöŵš îñ å ñöţîƒîçåţîöñ.~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get scanBackground =>
      '[Ýöû çåñ ļéåṽé ţĥîš šçŕééñ. Ţĥé šçåñ ķééþš ŕûññîñĝ.~~~~~~~~~~~~~~~~]';

  @override
  String get scanNotifyButton => '[Šĥöŵ þŕöĝŕéšš îñ å ñöţîƒîçåţîöñ~~~~~~~~~]';

  @override
  String get scanCancelButton => '[Çåñçéļ~]';

  @override
  String get scanNotificationTitle => '[Šçåññîñĝ þĥöţöš~~~~]';

  @override
  String scanNotificationProgress(String stage, String done, String total) {
    return '[$stage · $done / $total~]';
  }

  @override
  String get scanNotificationChannel => '[Šçåñ þŕöĝŕéšš~~~]';

  @override
  String get compressNotificationTitle => '[Çöɱþŕéššîñĝ þĥöţöš~~~~~]';

  @override
  String compressNotificationProgress(String done, String total) {
    return '[$done / $total]';
  }

  @override
  String get compressNotificationChannel => '[Çöɱþŕéššîöñ þŕöĝŕéšš~~~~~]';

  @override
  String get compressCancelButton => '[Çåñçéļ~]';

  @override
  String get scanErrorTitle => '[Šçåñ šţöþþéð~~~]';

  @override
  String get scanNoAccessBody =>
      '[Þĥöţö åççéšš ŵåš ŕéɱöṽéð. Ñöţĥîñĝ ŵåš ðéļéţéð.~~~~~~~~~~~~~~~]';

  @override
  String get scanFailedBody =>
      '[Šöɱéţĥîñĝ ŵéñţ ŵŕöñĝ ðûŕîñĝ ţĥé šçåñ. Ñöţĥîñĝ ŵåš ðéļéţéð.~~~~~~~~~~~~~~~~~~~]';

  @override
  String get scanGrantAccessButton => '[Åļļöŵ åççéšš åĝåîñ~~~~~]';

  @override
  String get scanProgressLabel => '[Šçåñ þŕöĝŕéšš~~~]';

  @override
  String scanProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '[$doneString / $totalString]';
  }

  @override
  String get onboardingTitle => '[Šéé ŵĥý ýöûŕ þĥöñé îš ƒûļļ~~~~~~~~]';

  @override
  String get onboardingPermissionTitle =>
      '[Ñééðš åççéšš ţö þĥöţöš åñð ṽîðéöš~~~~~~~~~~]';

  @override
  String get onboardingPermissionBody =>
      '[Ţö ɱéåšûŕé šþåçé åñð ƒîñð ðûþļîçåţéš.~~~~~~~~~~~]';

  @override
  String get onboardingPrivacyTitle =>
      '[Þĥöţöš ñéṽéŕ ļéåṽé ýöûŕ þĥöñé~~~~~~~~~]';

  @override
  String get onboardingPrivacyBody =>
      '[Åļļ åñåļýšîš ŕûñš öñ ţĥé þĥöñé.~~~~~~~~~]';

  @override
  String get onboardingControlTitle => '[Ýöû ðéçîðé ŵĥåţ ţö ðéļéţé~~~~~~~]';

  @override
  String get onboardingControlBody =>
      '[Ñöţĥîñĝ îš ðéļéţéð ûñţîļ ýöû çöñƒîŕɱ.~~~~~~~~~~~]';

  @override
  String get onboardingAnalyticsTitle => '[Šéñð åñöñýɱöûš ðåţå~~~~~]';

  @override
  String get onboardingAnalyticsBody =>
      '[Ûšåĝé çöûñţš åñð éŕŕöŕš, ñö ƒîļé ñåɱéš öŕ þĥöţöš.~~~~~~~~~~~~~~~~]';

  @override
  String get onboardingPolicyLink => '[Þŕîṽåçý þöļîçý~~~]';

  @override
  String get onboardingLater => '[Ļåţéŕ]';

  @override
  String get onboardingAllow => '[Åļļöŵ åççéšš ţö þĥöţöš åñð ṽîðéöš~~~~~~~~~~]';

  @override
  String suggestionDuplicatesTitle(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ðûþļîçåţé þĥöţö ĝŕöûþš · $size',
      one: '$count ðûþļîçåţé þĥöţö ĝŕöûþ · $size',
    );
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String get suggestionDuplicatesBody => '[Ƒŕöɱ ţĥé ļåšţ šçåñ~~~~~]';

  @override
  String suggestionTrashTitle(String size) {
    return '[Ţŕåšĥ ĥöļðš $size~~~]';
  }

  @override
  String get suggestionTrashBody =>
      '[Šţîļļ ţåķéš ûþ šþåçé ûñţîļ ýöû ðéļéţé îţ ƒöŕ ĝööð~~~~~~~~~~~~~~~~]';

  @override
  String get neverScannedTitle => '[Ñöţ šçåññéð ýéţ~~~~]';

  @override
  String get neverScannedBody =>
      '[Šçåñ ţö ƒîñð ðûþļîçåţé åñð ƀûŕšţ þĥöţöš. Þĥöţöš ñéṽéŕ ļéåṽé ýöûŕ ðéṽîçé.~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get noDuplicatesTitle => '[Ñö ðûþļîçåţéš ƒöûñð~~~~~]';

  @override
  String get noDuplicatesBody =>
      '[Ţĥé ļåšţ šçåñ ƒöûñð ñö ðûþļîçåţé öŕ ƀûŕšţ þĥöţöš.~~~~~~~~~~~~~~~~]';

  @override
  String get limitedAccessBanner =>
      '[Ýöû öñļý åļļöŵéð šöɱé þĥöţöš. Ƒîĝûŕéš åñð šçåñ ŕéšûļţš åŕé îñçöɱþļéţé.~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get limitedAccessAllowAll => '[Åļļöŵ åļļ~~]';

  @override
  String get resultsTitle => '[Šçåñ ŕéšûļţš~~~]';

  @override
  String resultsGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'çåñ ƀé ƒŕééð ƒŕöɱ $count ĝŕöûþš',
      one: 'çåñ ƀé ƒŕééð ƒŕöɱ $count ĝŕöûþ',
    );
    return '[$_temp0~~~~~~~]';
  }

  @override
  String resultsSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ûñŕéåðåƀļé îţéɱš šķîþþéð',
      one: '$count ûñŕéåðåƀļé îţéɱ šķîþþéð',
    );
    return '[$_temp0~~~~~~~]';
  }

  @override
  String resultsScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ļööķéð åţ $count þĥöţöš',
      one: 'Ļööķéð åţ $count þĥöţö',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String resultsJoin(String first, String second) {
    return '[$first · $second]';
  }

  @override
  String get filterLabel => '[Ƒîļţéŕ ĝŕöûþš~~~]';

  @override
  String get filterAll => '[Åļļ]';

  @override
  String get filterExact => '[100% îðéñţîçåļ~~~]';

  @override
  String get filterBurst => '[Ɓûŕšţ]';

  @override
  String get filterSimilar => '[Šîɱîļåŕ~]';

  @override
  String groupTitleExact(String size) {
    return '[100% îðéñţîçåļ · ƒŕééš $size~~~~~~~]';
  }

  @override
  String groupTitleBurst(String size) {
    return '[Ɓûŕšţ · ƒŕééš $size~~~]';
  }

  @override
  String groupTitleSimilar(String size) {
    return '[Šîɱîļåŕ · ƒŕééš $size~~~~]';
  }

  @override
  String get groupSelectLabel =>
      '[Šéļéçţ åļļ þĥöţöš éẋçéþţ ţĥé ķéþţ öñé~~~~~~~~~~~]';

  @override
  String get thumbKeep => '[Ķééþ]';

  @override
  String thumbLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Þĥöţö $position, ķéþţ, ñöţ šéļéçţéð',
      'selected': 'Þĥöţö $position, šéļéçţéð',
      'other': 'Þĥöţö $position, ñöţ šéļéçţéð',
    });
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String thumbMoreLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šĥöŵ $count ɱöŕé þĥöţöš',
      one: 'Šĥöŵ $count ɱöŕé þĥöţö',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String get resultsEmptyTitle => '[Ñö ðûþļîçåţé þĥöţöš ƒöûñð~~~~~~~]';

  @override
  String get resultsHomeButton => '[Ɓåçķ ţö Ĥöɱé~~~]';

  @override
  String get adLabel => '[Åð]';

  @override
  String get resultsErrorBody =>
      '[Çöûļð ñöţ ŕéåð ţĥé šçåñ ŕéšûļţ. Ñöţĥîñĝ ŵåš ðéļéţéð.~~~~~~~~~~~~~~~~~]';

  @override
  String get resultsRescanButton => '[Šçåñ åĝåîñ~~]';

  @override
  String get resultsFilterEmptyExact => '[Ñö îðéñţîçåļ ĝŕöûþš ļéƒţ~~~~~~~]';

  @override
  String get resultsFilterEmptyBurst => '[Ñö ƀûŕšţ ĝŕöûþš ļéƒţ~~~~~]';

  @override
  String get resultsFilterEmptyBody =>
      '[Ţĥé öţĥéŕ ĝŕöûþš åŕé šţîļļ ţĥéŕé.~~~~~~~~~~]';

  @override
  String get resultsShowAll => '[Šĥöŵ åļļ~]';

  @override
  String get resultsSimilarButton =>
      '[Ƒîñð šîɱîļåŕ þĥöţöš îñ ýöûŕ ļîƀŕåŕý~~~~~~~~~~~]';

  @override
  String whatIfSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count îţéɱš šéļéçţéð',
      one: '$count îţéɱ šéļéçţéð',
    );
    return '[$_temp0 · $size~~~~~]';
  }

  @override
  String get resultsSimilarButtonPro =>
      '[Ƒîñð šîɱîļåŕ þĥöţöš îñ ýöûŕ ļîƀŕåŕý · Þŕö~~~~~~~~~~~~~]';

  @override
  String whatIfTrashNote(String size) {
    return '[Îñ ţĥé ţŕåšĥ, $size šţîļļ ţåķéš ûþ šþåçé ûñţîļ ýöû ðéļéţé îţ ƒöŕ ĝööð.~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get similarTitle => '[Šîɱîļåŕ þĥöţöš~~~]';

  @override
  String get whatIfTrashButton =>
      '[Ṁöṽé ţö ţŕåšĥ · ûñðö ŵîţĥîñ 30 ðåýš~~~~~~~~~~~]';

  @override
  String similarSummary(String groups) {
    return '[$groups. Ñöţĥîñĝ îš šéļéçţéð ýéţ.~~~~~~~~]';
  }

  @override
  String whatIfDeleteButton(String size) {
    return '[Ðéļéţé ƒöŕ ĝööð · ƒŕéé $size ñöŵ~~~~~~~~]';
  }

  @override
  String get similarEmptyTitle => '[Ñö šîɱîļåŕ þĥöţöš ƒöûñð~~~~~~~]';

  @override
  String whatIfCleanButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çļéåñ ûþ $count îţéɱš',
      one: 'Çļéåñ ûþ $count îţéɱ',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String get similarBackButton => '[Ɓåçķ ţö ŕéšûļţš~~~~]';

  @override
  String get whatIfBarLabel => '[Šéļéçţéð îţéɱš~~~]';

  @override
  String get whatIfClose => '[Çļöšé]';

  @override
  String get homeNoAccessTitle => '[Ñö åççéšš ţö þĥöţöš~~~~~]';

  @override
  String get homeNoAccessBody =>
      '[Åļļöŵ åççéšš ţö ƒîñð ðûþļîçåţéš. Þĥöţöš ñéṽéŕ ļéåṽé ýöûŕ þĥöñé.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get homeNoAccessButton => '[Åļļöŵ åççéšš~~~]';

  @override
  String get audioNotGrantedNote =>
      '[Åûðîö åççéšš îš ñöţ åļļöŵéð, šö ţĥîš þåŕţ îš çöûñţéð îñ “Åþþš, šýšţéɱ åñð öţĥéŕ”.~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get viewProgressButton => '[Ṽîéŵ þŕöĝŕéšš~~~]';

  @override
  String otherSheetTitle(String size) {
    return '[Åþþš, šýšţéɱ åñð öţĥéŕ · $size~~~~~~~]';
  }

  @override
  String get otherSheetIntro =>
      '[Ţĥîš îš ţĥé ŕéšţ öƒ ûšéð šþåçé åƒţéŕ þĥöţöš, ṽîðéöš åñð åûðîö åŕé ţåķéñ öûţ. Îţ îñçļûðéš:~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get otherSheetApps => '[Åþþš åñð ţĥéîŕ ðåţå~~~~~]';

  @override
  String get otherSheetSystem => '[Ţĥé öþéŕåţîñĝ šýšţéɱ~~~~~]';

  @override
  String get otherSheetFiles => '[Ðöçûɱéñţš åñð öţĥéŕ ƒîļéš~~~~~~~]';

  @override
  String get otherSheetNoListing =>
      '[ĶééþŠîƒţ ðöéš ñöţ åšķ ƒöŕ þéŕɱîššîöñ ţö ļîšţ ţĥîš þåŕţ.~~~~~~~~~~~~~~~~~~]';

  @override
  String get otherSheetLimitedWarning =>
      '[Îţ šţîļļ îñçļûðéš þĥöţöš åñð åûðîö ţĥé åþþ îš ñöţ åļļöŵéð ţö šéé.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get otherSheetPhotosWarning =>
      '[Îţ šţîļļ îñçļûðéš þĥöţöš åñð ṽîðéöš ţĥé åþþ îš ñöţ åļļöŵéð ţö šéé.~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get otherSheetAudioWarning =>
      '[Îţ šţîļļ îñçļûðéš åûðîö ţĥé åþþ îš ñöţ åļļöŵéð ţö šéé.~~~~~~~~~~~~~~~~~]';

  @override
  String get otherSheetGotIt => '[Ĝöţ îţ~]';

  @override
  String compareTitle(int position, int total) {
    return '[Çöɱþåŕé · $position / $total~~~]';
  }

  @override
  String get compareTitleSingle => '[Þĥöţö]';

  @override
  String get comparePrevious => '[Þŕéṽîöûš þĥöţö~~~]';

  @override
  String get compareNext => '[Ñéẋţ þĥöţö~~]';

  @override
  String get compareErrorTitle => '[Çåñ’ţ öþéñ ţĥé þĥöţö~~~~~]';

  @override
  String get compareErrorBody =>
      '[Ţĥé ƒîļé ɱåý ĥåṽé ƀééñ ðéļéţéð öŕ ðåɱåĝéð.~~~~~~~~~~~~~]';

  @override
  String get compareBack => '[Ɓåçķ]';

  @override
  String compareInfoTime(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.Hms(localeName);
    final String whenString = whenDateFormat.format(when);

    return '[$width × $height · $size · $whenString~~]';
  }

  @override
  String compareInfoDate(int width, int height, String size, DateTime when) {
    final intl.DateFormat whenDateFormat = intl.DateFormat.yMd(localeName);
    final String whenString = whenDateFormat.format(when);

    return '[$width × $height · $size · $whenString~~]';
  }

  @override
  String groupScreenPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš',
      one: '$count þĥöţö',
    );
    return '[$_temp0~]';
  }

  @override
  String get groupFallbackTitle => '[Þĥöţö ĝŕöûþ~~]';

  @override
  String get groupKeepThis => '[Ķééþ ţĥîš þĥöţö~~~~]';

  @override
  String groupSelectPhoto(int position) {
    return '[Šéļéçţ þĥöţö $position~~~]';
  }

  @override
  String groupPhotoLabel(int position, String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'kept': 'Ṽîéŵ þĥöţö $position, ķéþţ',
      'other': 'Ṽîéŵ þĥöţö $position',
    });
    return '[$_temp0~~~~]';
  }

  @override
  String groupPhotoInfo(DateTime date, DateTime time, String size) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMd(localeName);
    final String dateString = dateDateFormat.format(date);
    final intl.DateFormat timeDateFormat = intl.DateFormat.jm(localeName);
    final String timeString = timeDateFormat.format(time);

    return '[$dateString $timeString · $size]';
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

    return '[$dateString $timeString · $size · $folder~]';
  }

  @override
  String get groupEmptyTitle => '[Ţĥîš ĝŕöûþ îš ĝöñé~~~~~]';

  @override
  String get groupEmptyBody =>
      '[Ţĥé þĥöţöš ŵéŕé ðéļéţéð öŕ çĥåñĝéð éļšéŵĥéŕé.~~~~~~~~~~~~~~]';

  @override
  String get groupEmptyButton => '[Ɓåçķ ţö ŕéšûļţš~~~~]';

  @override
  String get groupErrorTitle => '[Çåñ’ţ ŕéåð ţĥîš ĝŕöûþ~~~~~~]';

  @override
  String get groupErrorBody => '[Ñöţĥîñĝ ŵåš ðéļéţéð.~~~~~]';

  @override
  String get compareKeepLower => '[Ķééþ ţĥé ļöŵéŕ þĥöţö îñšţéåð~~~~~~~~]';

  @override
  String cleanupTrashedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ṁöṽéð $count îţéɱš ţö ţĥé ţŕåšĥ',
      one: 'Ṁöṽéð $count îţéɱ ţö ţĥé ţŕåšĥ',
    );
    return '[$_temp0~~~~~~~]';
  }

  @override
  String get cleanupTrashedBody =>
      '[Ñö šþåçé îš ƒŕééð ûñţîļ ýöû éɱþţý ţĥé ţŕåšĥ, öŕ åƒţéŕ 30 ðåýš åţ ɱöšţ.~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String cleanupPartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Ṁöṽéð $done îţéɱš, ',
      one: 'Ṁöṽéð $done îţéɱ, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left ļéƒţ',
      one: '$left ļéƒţ',
    );
    return '[$_temp0$_temp1~~~~~]';
  }

  @override
  String cleanupPartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count îţéɱš çöûļð ñöţ ƀé ɱöṽéð åñð åŕé šţîļļ ŵĥéŕé ţĥéý ŵéŕé.',
      one: '$count îţéɱ çöûļð ñöţ ƀé ɱöṽéð åñð îš šţîļļ ŵĥéŕé îţ ŵåš.',
    );
    return '[$_temp0~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get cleanupFreedNow => '[Ƒŕééð ñöŵ~~]';

  @override
  String get cleanupHeldInTrash => '[Ĥéļð îñ ţĥé ţŕåšĥ~~~~]';

  @override
  String get cleanupEmptyTrashButton => '[Éɱþţý ţĥé ţŕåšĥ~~~~]';

  @override
  String get cleanupUndoButton => '[Ûñðö]';

  @override
  String cleanupRetryButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ŕéţŕý $count îţéɱš',
      one: 'Ŕéţŕý $count îţéɱ',
    );
    return '[$_temp0~~~]';
  }

  @override
  String get cleanupDoneButton => '[Ðöñé]';

  @override
  String get cleanupTrashing => '[Ṁöṽîñĝ ţö ţĥé ţŕåšĥ~~~~~]';

  @override
  String get cleanupTrashFailed =>
      '[Ñöţĥîñĝ ŵåš ɱöṽéð ţö ţĥé ţŕåšĥ. Ţŕý åĝåîñ.~~~~~~~~~~~~~]';

  @override
  String cleanupDeletedTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ðéļéţéð $count îţéɱš þéŕɱåñéñţļý',
      one: 'Ðéļéţéð $count îţéɱ þéŕɱåñéñţļý',
    );
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String cleanupDeletedFree(String free, String total) {
    return '[$free ƒŕéé öƒ $total.~~]';
  }

  @override
  String cleanupDeletePartialTitle(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Ðéļéţéð $done îţéɱš, ',
      one: 'Ðéļéţéð $done îţéɱ, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left ļéƒţ',
      one: '$left ļéƒţ',
    );
    return '[$_temp0$_temp1~~~~~~]';
  }

  @override
  String cleanupDeletePartialBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count îţéɱš çöûļð ñöţ ƀé ðéļéţéð åñð åŕé šţîļļ ŵĥéŕé ţĥéý ŵéŕé.',
      one: '$count îţéɱ çöûļð ñöţ ƀé ðéļéţéð åñð îš šţîļļ ŵĥéŕé îţ ŵåš.',
    );
    return '[$_temp0~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get cleanupDeleting => '[Ðéļéţîñĝ~]';

  @override
  String get cleanupDeleteFailed =>
      '[Šöɱéţĥîñĝ ŵéñţ ŵŕöñĝ ŵĥîļé ðéļéţîñĝ. Šçåñ åĝåîñ ţö ûþðåţé ţĥé ļîšţ.~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get cleanupRestoring => '[Ŕéšţöŕîñĝ~~]';

  @override
  String cleanupRestored(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ŕéšţöŕéð $count îţéɱš',
      one: 'Ŕéšţöŕéð $count îţéɱ',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String cleanupRestorePartial(int done, int left) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Ŕéšţöŕéð $done îţéɱš, ',
      one: 'Ŕéšţöŕéð $done îţéɱ, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left šţîļļ îñ ţĥé ţŕåšĥ',
      one: '$left šţîļļ îñ ţĥé ţŕåšĥ',
    );
    return '[$_temp0$_temp1~~~~~~~~~~~]';
  }

  @override
  String get cleanupRestoreFailed =>
      '[Çöûļðñ\'ţ ŕéšţöŕé. Ţĥé îţéɱš åŕé šţîļļ îñ ţĥé ţŕåšĥ.~~~~~~~~~~~~~~~~]';

  @override
  String get trashHeldNote =>
      '[ĥéļð îñ ţĥé ţŕåšĥ, šţîļļ ţåķîñĝ ûþ šþåçé. Ţĥé šýšţéɱ ðéļéţéš îţ þéŕɱåñéñţļý åƒţéŕ 30 ðåýš åţ ɱöšţ.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get historyTitle => '[Çļéåñûþ ĥîšţöŕý~~~~]';

  @override
  String trashItemDetails(String size, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ðåýš ļéƒţ',
      one: '$days ðåý ļéƒţ',
    );
    return '[$size · $_temp0~~~]';
  }

  @override
  String get trashItemPhoto => '[Þĥöţö]';

  @override
  String get trashItemVideo => '[Ṽîðéö]';

  @override
  String get trashEmptyTitle => '[Ţĥé ţŕåšĥ îš éɱþţý~~~~~]';

  @override
  String get trashEmptyBody =>
      '[Îţéɱš ýöû ɱöṽé ĥéŕé çåñ ƀé ŕéšţöŕéð ƒöŕ 30 ðåýš.~~~~~~~~~~~~~~~]';

  @override
  String get trashErrorTitle => '[Çöûļðñ’ţ ŕéåð ţĥé ţŕåšĥ~~~~~~~]';

  @override
  String get trashErrorBody => '[Ñöţĥîñĝ ĥåš çĥåñĝéð.~~~~~]';

  @override
  String get trashNoAccessTitle => '[Þĥöţö åñð ṽîðéö åççéšš îš öƒƒ~~~~~~~~~]';

  @override
  String get trashNoAccessBody =>
      '[Åļļöŵ åççéšš ţö šéé ŵĥåţ îš îñ ţĥé ţŕåšĥ åñð ĥöŵ ɱûçĥ šþåçé îţ ĥöļðš.~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String categoryTitle(String name, String size) {
    return '[$name · $size]';
  }

  @override
  String get categorySortNote => '[Šöŕţéð ƀý šîžé, ļåŕĝéšţ ƒîŕšţ.~~~~~~~~~]';

  @override
  String categoryItemDetails(String size, String date) {
    return '[$size · $date]';
  }

  @override
  String categorySelectItem(String name) {
    return '[Šéļéçţ $name~]';
  }

  @override
  String get categoryEmptyPhotosTitle => '[Ñö þĥöţöš ýéţ~~~]';

  @override
  String get categoryEmptyPhotosBody =>
      '[Þĥöţöš öñ ţĥîš þĥöñé ŵîļļ šĥöŵ ûþ ĥéŕé.~~~~~~~~~~~~]';

  @override
  String get categoryEmptyVideosTitle => '[Ñö ṽîðéöš ýéţ~~~]';

  @override
  String get categoryEmptyVideosBody =>
      '[Ṽîðéöš öñ ţĥîš þĥöñé ŵîļļ šĥöŵ ûþ ĥéŕé.~~~~~~~~~~~~]';

  @override
  String get categoryErrorTitle => '[Çöûļðñ’ţ ŕéåð ţĥé ļîšţ~~~~~~]';

  @override
  String get categoryErrorBody => '[Ţŕý åĝåîñ îñ å ɱöɱéñţ.~~~~~~]';

  @override
  String get categoryMoreFailed => '[Çöûļðñ’ţ ļöåð ɱöŕé~~~~~]';

  @override
  String get categoryOpenFailed => '[Ñö åþþ çåñ öþéñ ţĥîš ƒîļé.~~~~~~~~]';

  @override
  String get categoryNoAccessBody =>
      '[Åļļöŵ åççéšš ţö ļîšţ ýöûŕ þĥöţöš åñð ṽîðéöš ƀý šîžé.~~~~~~~~~~~~~~~~~]';

  @override
  String get categoryAudioNoAccessTitle => '[Åûðîö åççéšš îš öƒƒ~~~~~]';

  @override
  String get categoryAudioNoAccessBody =>
      '[Ûšéð öñļý ƒöŕ ţĥîš ļîšţ. Ţĥé ŕéšţ öƒ ţĥé åþþ ŵöŕķš åš ûšûåļ.~~~~~~~~~~~~~~~~~~~]';

  @override
  String get categoryEmptyAudioTitle => '[Ñö åûðîö ƒîļéš ýéţ~~~~~]';

  @override
  String get categoryEmptyAudioBody =>
      '[Åûðîö ƒîļéš öñ ţĥîš þĥöñé ŵîļļ šĥöŵ ûþ ĥéŕé.~~~~~~~~~~~~~~]';

  @override
  String get categoryItemAudio => '[Åûðîö ƒîļé~~]';

  @override
  String get trashSelectAll => '[Šéļéçţ åļļ~~]';

  @override
  String trashSelected(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count îţéɱš šéļéçţéð',
      one: '$count îţéɱ šéļéçţéð',
    );
    return '[$_temp0 · $size~~~~~]';
  }

  @override
  String get trashBarLabel => '[Šéļéçţéð îţéɱš~~~]';

  @override
  String get trashRestoreButton => '[Ŕéšţöŕé~]';

  @override
  String get trashActionsButton => '[Ðéļéţé öŕ ŕéšţöŕé~~~~]';

  @override
  String trashDeleted(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ðéļéţéð $count îţéɱš þéŕɱåñéñţļý',
      one: 'Ðéļéţéð $count îţéɱ þéŕɱåñéñţļý',
    );
    return '[$_temp0 · ƒŕééð $size~~~~~~~~~~~]';
  }

  @override
  String get trashDeleteFailed =>
      '[Çöûļðñ\'ţ ðéļéţé. Ţĥé ļîšţ ĥåš ƀééñ ŕéåð åĝåîñ.~~~~~~~~~~~~~~~]';

  @override
  String get historyFreedNote =>
      '[ƒŕééð ƀý ðéļéţîñĝ ƒöŕ ĝööð. Ṁöṽîñĝ ţö ţĥé ţŕåšĥ îš ñöţ çöûñţéð.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String historyDetails(String date, String size) {
    return '[$date · $size]';
  }

  @override
  String historyDetailsFreed(String date, String size) {
    return '[$date · ƒŕééð $size~~]';
  }

  @override
  String get historyEmptyTitle => '[Ñö çļéåñûþš ýéţ~~~~]';

  @override
  String get historyEmptyBody =>
      '[Éṽéŕý ðéļéţé öŕ ŕéšţöŕé îš ŕéçöŕðéð ĥéŕé.~~~~~~~~~~~~~]';

  @override
  String get historyErrorTitle => '[Çöûļðñ’ţ ŕéåð ţĥé ĥîšţöŕý~~~~~~~]';

  @override
  String get historyErrorBody => '[Ýöûŕ þĥöţöš åŕé ñöţ åƒƒéçţéð.~~~~~~~~~]';

  @override
  String get settingsPolicyOffline =>
      '[Ñö ñéţŵöŕķ, šö ţĥé þŕîṽåçý þöļîçý çåñ’ţ öþéñ ýéţ.~~~~~~~~~~~~~~~~]';

  @override
  String get settingsAdChoices => '[Åð þŕîṽåçý çĥöîçéš~~~~~]';

  @override
  String get settingsAdChoicesOffline =>
      '[Ñö ñéţŵöŕķ, šö åð þŕîṽåçý çĥöîçéš çåñ’ţ öþéñ ýéţ.~~~~~~~~~~~~~~~~]';

  @override
  String get languageTitle => '[Ļåñĝûåĝé~]';

  @override
  String get languageSystem => '[Šýšţéɱ ðéƒåûļţ~~~]';

  @override
  String get translationReportTitle => '[Ŕéþöŕţ å ţŕåñšļåţîöñ éŕŕöŕ~~~~~~~~]';

  @override
  String get translationReportSubject => '[ĶééþŠîƒţ ţŕåñšļåţîöñ éŕŕöŕ~~~~~~~~]';

  @override
  String translationReportBody(String language, String version) {
    return '[Šçŕééñ:\n\nŢéẋţ ţĥåţ îš ŵŕöñĝ:\n\nƁéţţéŕ ţéẋţ:\n\n---\nÅþþ ļåñĝûåĝé: $language\nÅþþ ṽéŕšîöñ: $version~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get proTitle => '[ĶééþŠîƒţ Þŕö~~~]';

  @override
  String get proTagline => '[Öñé þûŕçĥåšé, ñö šûƀšçŕîþţîöñ.~~~~~~~~~]';

  @override
  String get proColFeature => '[Ƒéåţûŕé~]';

  @override
  String get proColFree => '[Ƒŕéé]';

  @override
  String get proColPro => '[Þŕö]';

  @override
  String get proIncluded => '[Îñçļûðéð~]';

  @override
  String get proFeatureAnalysis =>
      '[Šţöŕåĝé åñåļýšîš, Ŵĥåţ-îƒ, ŕéåšöñš~~~~~~~~~~]';

  @override
  String get proFeatureDuplicates => '[Ðûþļîçåţé åñð ƀûŕšţ þĥöţöš~~~~~~~~]';

  @override
  String get proFeatureSimilar =>
      '[Šîɱîļåŕ þĥöţöš åçŕöšš ýöûŕ ļîƀŕåŕý~~~~~~~~~~]';

  @override
  String get proFeatureAds => '[Åðš]';

  @override
  String get proNotIncluded => '[Ñöţ îñçļûðéð~~~]';

  @override
  String get proAdsFree => '[Ýéš]';

  @override
  String get proAdsPro => '[Ñö]';

  @override
  String proBuyButton(String price) {
    return '[Ɓûý öñçé · $price~~]';
  }

  @override
  String get proPriceLoading => '[Ĝéţţîñĝ þŕîçé…~~~]';

  @override
  String get proPriceError =>
      '[Çöûļðñ’ţ ĝéţ ţĥé þŕîçé. Çĥéçķ ýöûŕ ñéţŵöŕķ çöññéçţîöñ.~~~~~~~~~~~~~~~~~]';

  @override
  String get proPending =>
      '[Þûŕçĥåšé þéñðîñĝ. Þŕö ûñļöçķš ŵĥéñ Ĝööĝļé Þļåý çöñƒîŕɱš.~~~~~~~~~~~~~~~~~~]';

  @override
  String get proNotFound => '[Ñö þûŕçĥåšé ƒöûñð öñ ţĥîš åççöûñţ.~~~~~~~~~~]';

  @override
  String get proRestoreFailed =>
      '[Çöûļðñ’ţ ŕéåçĥ Ĝööĝļé Þļåý. Ţŕý åĝåîñ.~~~~~~~~~~~~]';

  @override
  String get proBuyFailed =>
      '[Çöûļðñ’ţ çöɱþļéţé ţĥé þûŕçĥåšé. Ţŕý åĝåîñ.~~~~~~~~~~~~~]';

  @override
  String get proSuccessTitle => '[ĶééþŠîƒţ Þŕö îš öñ~~~~~]';

  @override
  String get proSuccessBody => '[Åðš åŕé öƒƒ.~~~]';

  @override
  String get proContinue => '[Çöñţîñûé~]';

  @override
  String get proRestoreButton => '[Ŕéšţöŕé þûŕçĥåšé~~~~]';

  @override
  String get proClose => '[Çļöšé]';

  @override
  String get settingsProSubtitle => '[Ñö åðš, öñé-ţîɱé þûŕçĥåšé~~~~~~~]';

  @override
  String get settingsProOwned => '[Ûñļöçķéð. Ñö åðš.~~~~]';

  @override
  String get settingsProPending =>
      '[Ŵåîţîñĝ ƒöŕ Ĝööĝļé Þļåý ţö çöñƒîŕɱ~~~~~~~~~~]';

  @override
  String get proRestoredSnack => '[Þŕö ŕéšţöŕéð~~~]';

  @override
  String get settingsSensitivityTitle => '[Šîɱîļåŕ þĥöţö šéñšîţîṽîţý~~~~~~~]';

  @override
  String get settingsSensitivityBody =>
      '[Šţŕîçţéŕ ɱéåñš ƒéŵéŕ ɱîšţåķéš.~~~~~~~~~]';

  @override
  String get settingsSensitivityLabel => '[Šéñšîţîṽîţý~~]';

  @override
  String get settingsSensitivityPro => '[Þŕö]';

  @override
  String get compressTitle => '[Çöɱþŕéšš þĥöţöš~~~~]';

  @override
  String get compressLevelLabel => '[Çöɱþŕéššîöñ ļéṽéļ~~~~]';

  @override
  String get compressLevelSafe => '[Šåƒé]';

  @override
  String get compressLevelBalanced => '[Ɓåļåñçéð~]';

  @override
  String get compressLevelMax => '[Ṁåẋîɱûɱ~]';

  @override
  String get compressDescSafe =>
      '[Ķééþš ţĥé ƒûļļ ŕéšöļûţîöñ, ţĥé ðåţé åñð ţĥé ðéţåîļš öƒ éåçĥ þĥöţö.~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressDescBalanced =>
      '[Ŕéðûçéš ţĥé šîžé ɱöðéŕåţéļý åñð ķééþš ţĥé ðåţé åñð ţĥé ðéţåîļš öƒ éåçĥ þĥöţö.~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressDescMax =>
      '[Ṁåķéš ţĥé šɱåļļéšţ ƒîļéš åñð ķééþš ţĥé ðåţé åñð ţĥé ðéţåîļš öƒ éåçĥ þĥöţö. Ƒîñé ðéţåîļ ɱåý šöƒţéñ.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressFilterLabel => '[Çöɱþŕéššîöñ šţåţûš~~~~~]';

  @override
  String get compressFilterNot => '[Ñöţ çöɱþŕéššéð~~~]';

  @override
  String get compressFilterDone => '[Çöɱþŕéššéð~~]';

  @override
  String get compressDoneNote =>
      '[Îñçļûðéš çöɱþŕéššéð öŕîĝîñåļš åñð ţĥéîŕ çöþîéš. Ţĥéý çåññöţ ƀé çöɱþŕéššéð åĝåîñ.~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressBadge => '[Çöɱþŕéššéð~~]';

  @override
  String compressPhotoDone(int position) {
    return '[Þĥöţö $position, çöɱþŕéššéð~~~~~]';
  }

  @override
  String compressEstimate(String before, String after) {
    return '[$before → åƀöûţ $after~~]';
  }

  @override
  String get compressKept =>
      '[Ýöûŕ öŕîĝîñåļ þĥöţöš šţåý ûñţöûçĥéð.~~~~~~~~~~~]';

  @override
  String get compressPick => '[Þîçķ þĥöţöš ţö šéé ţĥé éšţîɱåţé.~~~~~~~~~~]';

  @override
  String get compressEstimating =>
      '[Çöɱþŕéššîñĝ å ƒéŵ þĥöţöš ţö éšţîɱåţé…~~~~~~~~~~~]';

  @override
  String get compressEstimateFailed =>
      '[Çöûļð ñöţ éšţîɱåţé ţĥé šåṽîñĝš.~~~~~~~~~]';

  @override
  String compressButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Çöɱþŕéšš $count þĥöţöš',
      one: 'Çöɱþŕéšš $count þĥöţö',
    );
    return '[$_temp0~~~~]';
  }

  @override
  String get compressScanning =>
      '[Å šçåñ îš ŕûññîñĝ. Ýöû çåñ çöɱþŕéšš ŵĥéñ îţ éñðš.~~~~~~~~~~~~~~~~]';

  @override
  String get compressNoLocation =>
      '[Çöɱþŕéššéð çöþîéš ŵîļļ ñöţ ķééþ ŵĥéŕé ţĥé þĥöţö ŵåš ţåķéñ, ƀéçåûšé ŕéåðîñĝ ţĥé ļöçåţîöñ îñ þĥöţöš îš ñöţ åļļöŵéð.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressAllow => '[Åļļöŵ]';

  @override
  String get compressEmptyTitle => '[Ñö þĥöţöš ţö çöɱþŕéšš~~~~~~]';

  @override
  String get compressEmptyBody =>
      '[Ýöûŕ þĥöţöš åŕé åļŕéåðý šɱåļļ, öŕ åççéšš îš ñöţ åļļöŵéð.~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressAllDoneTitle => '[Ñö þĥöţöš ļéƒţ ţö çöɱþŕéšš~~~~~~~~]';

  @override
  String get compressAllDoneBody =>
      '[Çöɱþŕéššéð þĥöţöš åŕé ûñðéŕ Çöɱþŕéššéð.~~~~~~~~~~~~]';

  @override
  String get compressViewDone => '[Ṽîéŵ çöɱþŕéššéð þĥöţöš~~~~~~]';

  @override
  String get compressErrorTitle => '[Çöûļð ñöţ ŕéåð ýöûŕ þĥöţöš~~~~~~~~]';

  @override
  String get compressErrorBody => '[Ñö ƒîļé ŵåš çŕéåţéð öŕ ðéļéţéð.~~~~~~~~~]';

  @override
  String get compressBusy =>
      '[Å šçåñ îš ŕûññîñĝ. Ţŕý åĝåîñ ŵĥéñ îţ éñðš.~~~~~~~~~~~~~]';

  @override
  String get compressStartFailed =>
      '[Çöûļð ñöţ šţåŕţ çöɱþŕéššîñĝ. Ţŕý åĝåîñ.~~~~~~~~~~~~]';

  @override
  String get compressRunTitle => '[Çöɱþŕéššîñĝ~~]';

  @override
  String compressProgress(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '[$doneString / $totalString]';
  }

  @override
  String get compressPreparing => '[Ĝéţţîñĝ ŕéåðý~~~]';

  @override
  String get compressProgressLabel => '[Çöɱþŕéššîöñ þŕöĝŕéšš~~~~~]';

  @override
  String compressResultDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ṁåðé $count çöɱþŕéššéð çöþîéš',
      one: 'Ṁåðé $count çöɱþŕéššéð çöþý',
    );
    return '[$_temp0~~~~~~~]';
  }

  @override
  String get compressResultSavedIn => '[Šåṽéð îñ Þîçţûŕéš/ĶééþŠîƒţ.~~~~~~~~]';

  @override
  String compressResultPartial(int done, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: 'Çöɱþŕéššéð $done þĥöţöš, ',
      one: 'Çöɱþŕéššéð $done þĥöţö, ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped šķîþþéð',
      one: '$skipped šķîþþéð',
    );
    return '[$_temp0$_temp1~~~~~~~~]';
  }

  @override
  String compressResultUnreadable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count þĥöţöš çöûļð ñöţ ƀé ŕéåð.',
      one: '$count þĥöţö çöûļð ñöţ ƀé ŕéåð.',
    );
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String compressResultNoGain(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count þĥöţöš åŕé åļŕéåðý šɱåļļ éñöûĝĥ; çöɱþŕéššîñĝ šåṽéš ñöţĥîñĝ ɱöŕé.',
      one:
          '$count þĥöţö îš åļŕéåðý šɱåļļ éñöûĝĥ; çöɱþŕéššîñĝ šåṽéš ñöţĥîñĝ ɱöŕé.',
    );
    return '[$_temp0~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String compressResultStopped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Šţöþþéð åƒţéŕ $count þĥöţöš',
      one: 'Šţöþþéð åƒţéŕ $count þĥöţö',
    );
    return '[$_temp0~~~~~~]';
  }

  @override
  String compressResultNoSpace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Öûţ öƒ šþåçé åƒţéŕ $count þĥöţöš',
      one: 'Öûţ öƒ šþåçé åƒţéŕ $count þĥöţö',
    );
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String compressResultKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ţĥé $count çöþîéš ɱåðé åŕé ķéþţ.',
      one: 'Ţĥé çöþý ɱåðé îš ķéþţ.',
    );
    return '[$_temp0~~~~~~~~]';
  }

  @override
  String get compressResultNoSpaceHint =>
      '[Ṁöṽé ţĥé öŕîĝîñåļš ţö ţĥé ţŕåšĥ, ţĥéñ ðéļéţé ţĥéɱ ƒöŕ ĝööð ţö ɱåķé ŕööɱ.~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressResultNoAccess => '[Þĥöţö åççéšš ŵåš ļöšţ.~~~~~~]';

  @override
  String get compressResultFailed =>
      '[Šöɱéţĥîñĝ ŵéñţ ŵŕöñĝ ŵĥîļé çöɱþŕéššîñĝ.~~~~~~~~~~~~]';

  @override
  String get compressResultOriginals => '[Öŕîĝîñåļš, ûñţöûçĥéð~~~~~]';

  @override
  String get compressResultCopies => '[Ñéŵ çöþîéš~~]';

  @override
  String compressResultExtra(String size) {
    return '[Ýöûŕ þĥöñé ñöŵ ûšéš $size ɱöŕé. Šþåçé ĝöéš ðöŵñ öñļý öñçé ţĥé öŕîĝîñåļš åŕé ðéļéţéð ƒöŕ ĝööð.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';
  }

  @override
  String get compressTrashOriginalsButton => '[Ṁöṽé öŕîĝîñåļš ţö ţŕåšĥ~~~~~~~]';

  @override
  String get compressKeepOriginalsButton => '[Ķééþ öŕîĝîñåļš~~~]';

  @override
  String get compressCopiesGone =>
      '[Ţĥé çöɱþŕéššéð çöþîéš åŕé ĝöñé öŕ çĥåñĝéð, šö ţĥé öŕîĝîñåļš šţåý.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressNoSpaceTitle =>
      '[Ñöţ éñöûĝĥ šþåçé ƒöŕ ţĥé çöþîéš~~~~~~~~~]';

  @override
  String get compressNoSpaceBody =>
      '[Ýöûŕ öŕîĝîñåļš åŕé ûñţöûçĥéð. Ƒŕéé ûþ šöɱé šþåçé, ţĥéñ ţŕý åĝåîñ.~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get compressFailedTitle => '[Çöûļð ñöţ çöɱþŕéšš ţĥé þĥöţöš~~~~~~~~~]';

  @override
  String get compressFailedBody =>
      '[Ýöûŕ öŕîĝîñåļš åŕé ûñţöûçĥéð. Ñö çöþý ŵåš ɱåðé.~~~~~~~~~~~~~~~]';

  @override
  String get compressNoAccessBody =>
      '[Þĥöţö åççéšš ŵåš ļöšţ. Ýöûŕ öŕîĝîñåļš åŕé ûñţöûçĥéð.~~~~~~~~~~~~~~~~~]';

  @override
  String get compressAllSmallTitle =>
      '[Þĥöţöš åŕé åļŕéåðý šɱåļļ éñöûĝĥ~~~~~~~~~]';

  @override
  String get compressAllSmallBody =>
      '[Çöɱþŕéššîñĝ ţĥéɱ ŵöûļð ñöţ šåṽé šþåçé, šö ñö çöþý ŵåš ɱåðé. Ýöûŕ öŕîĝîñåļš åŕé ûñţöûçĥéð.~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~]';

  @override
  String get homeToolsTitle => '[Ţööļš]';

  @override
  String get proFeatureCompress => '[Çöɱþŕéšš þĥöţöš ţö šåṽé šþåçé~~~~~~~~~]';
}
