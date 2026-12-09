import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('de'),
    Locale('en', 'XA'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(
      languageCode: 'zh',
      countryCode: 'TW',
      scriptCode: 'Hant',
    ),
  ];

  /// Brand name, never translated. App bar, task switcher and notifications.
  ///
  /// In en, this message translates to:
  /// **'KeepSift'**
  String get appTitle;

  /// Primary button on Home that starts a scan. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanButton;

  /// Label of the Home tab in the navigation bar (bottom on phones, side rail on wide screens). Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Label of the Trash tab in the navigation bar (bottom on phones, side rail on wide screens), and the title of that screen. System trash, where deleted files are held. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get navTrash;

  /// Label of the Settings tab in the navigation bar (bottom on phones, side rail on wide screens), and the title of that screen. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// First sentence of the reason line (§5.3) on a duplicate group card; the keeper sentence follows. Exact group: every photo is the same file. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Identical down to the byte.'**
  String get reasonGroupExact;

  /// First sentence of the reason line (§5.3) on a duplicate group card; the keeper sentence follows. Similar group of {count} photos. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} similar photo.} other{{count} similar photos.}}'**
  String reasonGroupSimilar(int count);

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. The keeper is marked favorite in the gallery. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo is a favorite.'**
  String get reasonKeepFavorite;

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. The keeper is the camera original (in DCIM); {bucket} is its folder name, e.g. Camera. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo is the original in {bucket}.'**
  String reasonKeepOriginal(String bucket);

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. The keeper has clearly more pixels than the others. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo has the highest resolution.'**
  String get reasonKeepHighestResolution;

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. The keeper is clearly sharper; {size} is its file size, e.g. "4.1 MB". Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo is the sharpest, {size}.'**
  String reasonKeepSharpest(String size);

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. The keeper is the biggest file; {size} is its file size. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo is the largest, {size}.'**
  String reasonKeepLargest(String size);

  /// Second sentence of the reason line (§5.3): why this photo is the keeper. Follows the group sentence. Nothing else sets the photos apart; the keeper was taken or added first. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'The kept photo is the oldest copy.'**
  String get reasonKeepEarliest;

  /// File size with its unit, base 1000 (§16.4). {value} is already formatted for the locale. Bytes. Max 6 characters besides the number.
  ///
  /// In en, this message translates to:
  /// **'{value} B'**
  String sizeBytes(String value);

  /// File size with its unit, base 1000 (§16.4). {value} is already formatted for the locale. Kilobytes. Max 6 characters besides the number.
  ///
  /// In en, this message translates to:
  /// **'{value} kB'**
  String sizeKilobytes(String value);

  /// File size with its unit, base 1000 (§16.4). {value} is already formatted for the locale. Megabytes. Max 6 characters besides the number.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String sizeMegabytes(String value);

  /// File size with its unit, base 1000 (§16.4). {value} is already formatted for the locale. Gigabytes. Max 6 characters besides the number.
  ///
  /// In en, this message translates to:
  /// **'{value} GB'**
  String sizeGigabytes(String value);

  /// Joins the group sentence and the keeper sentence of a reason (§5.3), both already translated. Keep the usual space, or none, between two sentences. No limit of its own; each sentence has one.
  ///
  /// In en, this message translates to:
  /// **'{group} {keeper}'**
  String reasonLine(String group, String keeper);

  /// First sentence of the reason line (§5.3) on a duplicate group card; the keeper sentence follows. Burst group: {count} photos taken within {seconds} seconds from first to last. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo taken within } other{{count} photos taken within }}{seconds, plural, one{{seconds} second} other{{seconds} seconds}}.'**
  String reasonGroupBurstSeconds(int count, int seconds);

  /// First sentence of the reason line (§5.3) on a duplicate group card; the keeper sentence follows. Burst group: {count} photos taken within {minutes} minutes from first to last. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo taken within } other{{count} photos taken within }}{minutes, plural, one{{minutes} minute} other{{minutes} minutes}}.'**
  String reasonGroupBurstMinutes(int count, int minutes);

  /// First sentence of the reason line (§5.3) on a duplicate group card; the keeper sentence follows. Burst group: {count} photos taken within {hours} hours from first to last. Wraps on the card. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo taken within } other{{count} photos taken within }}{hours, plural, one{{hours} hour} other{{hours} hours}}.'**
  String reasonGroupBurstHours(int count, int hours);

  /// Big number at the top of Home: how much storage is free. {size} is already formatted with its unit, e.g. "9.4 GB". Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'{size} free'**
  String storageFree(String size);

  /// Line under the big number on Home: used storage out of total. {used} and {total} are already formatted with their units, e.g. "118.6 GB". Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{used} used of {total}'**
  String storageUsed(String used, String total);

  /// Name of the photos category row on Home. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get categoryImages;

  /// Name of the videos category row on Home. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get categoryVideos;

  /// Name of the audio category row on Home. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get categoryAudio;

  /// Name of the fourth category row on Home: used space that photos, videos and audio do not account for. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Apps, system and other'**
  String get categoryOther;

  /// Replaces the size on the audio row of Home when the user has not granted audio access. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get categoryNoPermission;

  /// Screen-reader label of the storage bar on Home, reading every category size. The sizes are already formatted with their units. {audio} is a size or the phrase for "not measured". Read aloud, never shown; no length limit.
  ///
  /// In en, this message translates to:
  /// **'Photos {images}, videos {videos}, audio {audio}, other {other}, free {free}'**
  String rulerLabel(
    String images,
    String videos,
    String audio,
    String other,
    String free,
  );

  /// Replaces the audio size in the storage bar's screen-reader label when audio access is not granted. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'not measured'**
  String get rulerAudioNotMeasured;

  /// Banner on Home when reading the storage figures failed but an earlier reading is still shown. A Try again button follows it. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Cannot read device storage. Showing the last numbers.'**
  String get storageErrorBanner;

  /// Title of the full-screen error on Home when reading the storage figures failed and there is nothing earlier to show. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Cannot read storage'**
  String get storageErrorTitle;

  /// One sentence under the title of the full-screen error on Home. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while reading the phone storage. Try again.'**
  String get storageErrorBody;

  /// Button that repeats a failed action. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retryButton;

  /// Screen-reader label of the placeholder shown while Home loads. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingLabel;

  /// App bar title of the scanning screen. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get scanTitle;

  /// Heading shown while a scan starts and the amount of work is not known yet. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Getting ready'**
  String get scanPreparing;

  /// Scan stage 1 in the stage list on the scanning screen and in the scan notification: reading the media library. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Indexing your library'**
  String get scanStageIndexing;

  /// Scan stage 2 in the stage list on the scanning screen and in the scan notification: a quick comparison of file content. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Comparing content'**
  String get scanStageQuickHash;

  /// Scan stage 3 in the stage list on the scanning screen and in the scan notification: confirming exact duplicates. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Confirming identical photos'**
  String get scanStageFullHash;

  /// Scan stage 4 in the stage list on the scanning screen and in the scan notification: finding photos taken in quick succession. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Finding burst shots'**
  String get scanStageBurst;

  /// Scan stage 4 of a full-library scan in the stage list on the scanning screen and in the scan notification: reading each photo to compare it later. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Analyzing each photo'**
  String get scanStageAnalyze;

  /// Scan stage 5 of a full-library scan in the stage list on the scanning screen and in the scan notification: comparing every photo with every other. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Comparing the whole library'**
  String get scanStageCompare;

  /// Note under the stage list when notifications are available: the scan goes on if the user leaves. Wraps. Max 90 characters.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen. The scan keeps running and shows in a notification.'**
  String get scanBackgroundNotify;

  /// Note under the stage list when notifications are not allowed: the scan goes on if the user leaves. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen. The scan keeps running.'**
  String get scanBackground;

  /// Text button that asks the system for notification permission. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Show progress in a notification'**
  String get scanNotifyButton;

  /// Button that stops the scan, at the bottom of the scanning screen and on the scan notification. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get scanCancelButton;

  /// Title of the notification shown while a scan runs (N01). Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Scanning photos'**
  String get scanNotificationTitle;

  /// Text of the scan notification: the current stage name, then items processed out of the total, e.g. "Comparing content · 1,240 / 3,860". Numbers are formatted by locale. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'{stage} · {done} / {total}'**
  String scanNotificationProgress(String stage, String done, String total);

  /// Name of the notification channel for scan progress, shown in the system notification settings. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan progress'**
  String get scanNotificationChannel;

  /// Title of the notification shown while photos are being compressed into new copies (N04). Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressing photos'**
  String get compressNotificationTitle;

  /// Text of the compression notification: photos done out of the total, e.g. "7 / 18". Numbers are formatted by locale. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String compressNotificationProgress(String done, String total);

  /// Name of the notification channel for photo compression progress, shown in the system notification settings. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Compression progress'**
  String get compressNotificationChannel;

  /// Button on the compression notification (N04) that stops compressing photos; copies already made are kept. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get compressCancelButton;

  /// Title of the full-screen error when a scan stopped on its own. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan stopped'**
  String get scanErrorTitle;

  /// One sentence under the error title: the photo permission was withdrawn during the scan. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo access was removed. Nothing was deleted.'**
  String get scanNoAccessBody;

  /// One sentence under the error title: the scan failed for another reason. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong during the scan. Nothing was deleted.'**
  String get scanFailedBody;

  /// Button on the error that opens the system settings to allow photo access again. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access again'**
  String get scanGrantAccessButton;

  /// Screen-reader label of the scan progress bar. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan progress'**
  String get scanProgressLabel;

  /// Items processed out of the total in the current scan stage, e.g. "1,240 / 3,860". Numbers are formatted by locale. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String scanProgress(int done, int total);

  /// Title of the one-time onboarding screen. Wraps, centered. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'See why your phone is full'**
  String get onboardingTitle;

  /// Bold line of the first card point: why the app needs photo access. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Needs access to photos and videos'**
  String get onboardingPermissionTitle;

  /// Second line under it. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'To measure space and find duplicates.'**
  String get onboardingPermissionBody;

  /// Bold line of the second card point: photos stay on the device. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Photos never leave your phone'**
  String get onboardingPrivacyTitle;

  /// Second line under it. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'All analysis runs on the phone.'**
  String get onboardingPrivacyBody;

  /// Bold line of the third card point: the user decides what is deleted. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'You decide what to delete'**
  String get onboardingControlTitle;

  /// Second line under it. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Nothing is deleted until you confirm.'**
  String get onboardingControlBody;

  /// Label of the switch for anonymous usage data, off by default. Wraps. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Send anonymous data'**
  String get onboardingAnalyticsTitle;

  /// Line under the switch label. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Usage counts and errors, no file names or photos.'**
  String get onboardingAnalyticsBody;

  /// Link to the privacy policy. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get onboardingPolicyLink;

  /// Text button that skips the permission and goes to Home. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get onboardingLater;

  /// Main button that asks for photo and video access. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access to photos and videos'**
  String get onboardingAllow;

  /// Title of the tappable card on Home that opens the last scan result. {count} duplicate groups (exact and burst) that can free {size} (already formatted, e.g. 640 MB). Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} duplicate photo group · {size}} other{{count} duplicate photo groups · {size}}}'**
  String suggestionDuplicatesTitle(int count, String size);

  /// One line under the title of the card that opens the last scan result on Home. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'From the last scan'**
  String get suggestionDuplicatesBody;

  /// Title of the outlined card on Home that opens the Trash tab, shown while the system trash holds items. {size} is the size still held, already formatted (e.g. 1.2 GB). Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Trash holds {size}'**
  String suggestionTrashTitle(String size);

  /// One line under the title of the trash card on Home: the items still use space until they are deleted for good. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Still takes up space until you delete it for good'**
  String get suggestionTrashBody;

  /// Title of the card on Home shown before any scan has finished. Max 34 characters.
  ///
  /// In en, this message translates to:
  /// **'Not scanned yet'**
  String get neverScannedTitle;

  /// Sentence under the title of the never-scanned card on Home: what a scan finds, and that photos stay on the device. Wraps. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan to find duplicate and burst photos. Photos never leave your device.'**
  String get neverScannedBody;

  /// Title of the card on Home shown when the last scan finished and found no duplicate groups. Max 34 characters.
  ///
  /// In en, this message translates to:
  /// **'No duplicates found'**
  String get noDuplicatesTitle;

  /// Sentence under the title of the no-duplicates card on Home. Wraps. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'The last scan found no duplicate or burst photos.'**
  String get noDuplicatesBody;

  /// Banner above the content of Home and the scan result when the user allowed only some photos. A button follows it. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'You only allowed some photos. Figures and scan results are incomplete.'**
  String get limitedAccessBanner;

  /// Button on the limited-access banner that asks for access to all photos again. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow all'**
  String get limitedAccessAllowAll;

  /// App bar title of the scan result screen. Max 28 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan results'**
  String get resultsTitle;

  /// Line under the big reclaimable size on the scan result screen, first part: it follows a size such as 950 MB, so it reads 950 MB can be freed from 19 groups. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{can be freed from {count} group} other{can be freed from {count} groups}}'**
  String resultsGroups(int count);

  /// Second part of the line under the big size, and of the empty result line: items the scan could not read and left out. Shown only when {count} is above zero. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} unreadable item skipped} other{{count} unreadable items skipped}}'**
  String resultsSkipped(int count);

  /// First part of the line of the empty scan result: how many photos the scan looked at. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Looked at {count} photo} other{Looked at {count} photos}}'**
  String resultsScanned(int count);

  /// Joins two already translated parts of a line on the scan result screen with a middle dot. Keep the dot and the spaces unless the language uses another separator. Adds only the separator, so no limit of its own.
  ///
  /// In en, this message translates to:
  /// **'{first} · {second}'**
  String resultsJoin(String first, String second);

  /// Screen-reader label of the row of filter chips on the scan result screen. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Filter groups'**
  String get filterLabel;

  /// Filter chip: show every group. Max 16 characters.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// Filter chip: show only groups of photos identical down to the byte. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'100% identical'**
  String get filterExact;

  /// Filter chip: show only groups of photos taken in quick succession. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Burst'**
  String get filterBurst;

  /// Name of the group type for photos that look alike but were not taken in quick succession; the title of a group screen reads this and the photo count. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Similar'**
  String get filterSimilar;

  /// Title of a card of identical photos. {size} is the space the group frees, already formatted, e.g. 210 MB. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'100% identical · frees {size}'**
  String groupTitleExact(String size);

  /// Title of a card of burst photos. {size} is the space the group frees, already formatted, e.g. 96 MB. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Burst · frees {size}'**
  String groupTitleBurst(String size);

  /// Title of a card of similar photos. {size} is the space the group frees, already formatted, e.g. 120 MB. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Similar · frees {size}'**
  String groupTitleSimilar(String size);

  /// Screen-reader label of the checkbox on a group card. Max 55 characters.
  ///
  /// In en, this message translates to:
  /// **'Select all photos except the kept one'**
  String get groupSelectLabel;

  /// Badge on the photo of a group that stays after cleaning. Max 10 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get thumbKeep;

  /// Screen-reader label of a photo in a group card. {position} counts from 1. {state}: kept is the photo that stays, selected is picked for cleaning, other is not picked. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{state, select, kept{Photo {position}, kept, not selected} selected{Photo {position}, selected} other{Photo {position}, not selected}}'**
  String thumbLabel(int position, String state);

  /// Screen-reader label of the last tile of a group card that opens the whole group; the tile itself shows +{count}. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Show {count} more photo} other{Show {count} more photos}}'**
  String thumbMoreLabel(int count);

  /// Title of the scan result screen when the scan found no groups. Max 38 characters.
  ///
  /// In en, this message translates to:
  /// **'No duplicate photos found'**
  String get resultsEmptyTitle;

  /// Button on the empty scan result that returns to Home. Max 24 characters.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get resultsHomeButton;

  /// Small label above a banner ad on the scan result (S04). Max 16 characters.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get adLabel;

  /// Sentence of the scan result screen when the result cannot be read; it says nothing was deleted. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Could not read the scan result. Nothing was deleted.'**
  String get resultsErrorBody;

  /// Button on the scan result error that starts a new scan. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get resultsRescanButton;

  /// Title when the filter for identical photos has no group. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'No identical groups left'**
  String get resultsFilterEmptyExact;

  /// Title when the filter for burst photos has no group. Max 45 characters.
  ///
  /// In en, this message translates to:
  /// **'No burst groups left'**
  String get resultsFilterEmptyBurst;

  /// Sentence under the title when a filter has no group. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'The other groups are still there.'**
  String get resultsFilterEmptyBody;

  /// Button that clears the filter on the scan result screen. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get resultsShowAll;

  /// Button under the big size on the scan result screen that starts the full-library scan for similar photos. Max 48 characters.
  ///
  /// In en, this message translates to:
  /// **'Find similar photos in your library'**
  String get resultsSimilarButton;

  /// Total line of the bar at the bottom of the screen: how many items are selected and the space they take, {size} already formatted. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item selected} other{{count} items selected}} · {size}'**
  String whatIfSelected(int count, String size);

  /// The same button for a user without Pro: it ends with a middle dot and Pro, and opens the Pro screen. Keep Pro untranslated. Max 56 characters.
  ///
  /// In en, this message translates to:
  /// **'Find similar photos in your library · Pro'**
  String get resultsSimilarButtonPro;

  /// Sentence in the selection bar: moved items stay in the trash and still use {size} (already formatted) until deleted for good. Wraps. Max 90 characters.
  ///
  /// In en, this message translates to:
  /// **'In the trash, {size} still takes up space until you delete it for good.'**
  String whatIfTrashNote(String size);

  /// App bar title of the list of similar photos found by the full-library scan. Max 28 characters.
  ///
  /// In en, this message translates to:
  /// **'Similar photos'**
  String get similarTitle;

  /// Main button of the selection bar: moves the selected photos to the trash. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Move to trash · undo within 30 days'**
  String get whatIfTrashButton;

  /// Line under the big reclaimable size on the similar photos list. {groups} is the already translated phrase for the number of groups (see resultsGroups), so it reads 420 MB can be freed from 11 groups. Nothing is selected yet. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{groups}. Nothing is selected yet.'**
  String similarSummary(String groups);

  /// Button of the selection bar: deletes the selected photos for good. {size} is already formatted. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Delete for good · free {size} now'**
  String whatIfDeleteButton(String size);

  /// Title of the empty state when the full-library scan found no similar photos. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'No similar photos found'**
  String get similarEmptyTitle;

  /// Button of the compact selection bar for very large text; it opens a sheet with the two actions. Wraps. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Clean up {count} item} other{Clean up {count} items}}'**
  String whatIfCleanButton(int count);

  /// Button of the empty state of the similar photos list: goes back to the scan result screen. Max 24 characters.
  ///
  /// In en, this message translates to:
  /// **'Back to results'**
  String get similarBackButton;

  /// Screen-reader label of the selection bar. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Selected items'**
  String get whatIfBarLabel;

  /// Button that closes the sheet of the compact selection bar. Max 16 characters.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get whatIfClose;

  /// Title of the Home empty state shown when photo access is not granted. Wraps, centered. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'No access to photos'**
  String get homeNoAccessTitle;

  /// Sentence under the title of the no-access state on Home. Wraps, centered. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access to find duplicates. Photos never leave your phone.'**
  String get homeNoAccessBody;

  /// Button of the no-access state on Home that asks for photo access. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get homeNoAccessButton;

  /// Footnote under the category list on Home when audio access is not granted: the audio space is counted in the fourth row instead. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Audio access is not allowed, so this part is counted in “Apps, system and other”.'**
  String get audioNotGrantedNote;

  /// Replaces the Scan button on Home while a scan is running; opens the scanning screen. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'View progress'**
  String get viewProgressButton;

  /// Title of the Other sheet on Home: the amount of the rest of used space. {size} is already formatted, e.g. "33.6 GB". Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Apps, system and other · {size}'**
  String otherSheetTitle(String size);

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'This is the rest of used space after photos, videos and audio are taken out. It includes:'**
  String get otherSheetIntro;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'Apps and their data'**
  String get otherSheetApps;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'The operating system'**
  String get otherSheetSystem;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'Documents and other files'**
  String get otherSheetFiles;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'KeepSift does not ask for permission to list this part.'**
  String get otherSheetNoListing;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2) when photo access is limited and audio access is missing. Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'It still includes photos and audio the app is not allowed to see.'**
  String get otherSheetLimitedWarning;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2) when photo access is limited and audio access is granted. Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'It still includes photos and videos the app is not allowed to see.'**
  String get otherSheetPhotosWarning;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2) when only audio access is missing. Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'It still includes audio the app is not allowed to see.'**
  String get otherSheetAudioWarning;

  /// Text of the Other sheet on Home (SYSTEM_DESIGN §5.2). Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get otherSheetGotIt;

  /// App bar title of the photo compare screen. {position} counts from 1 and includes the kept photo. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Compare · {position} / {total}'**
  String compareTitle(int position, int total);

  /// App bar title of the photo viewer opened from a category. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get compareTitleSingle;

  /// Button under the compare screen that shows the previous photo; replaces swiping. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Previous photo'**
  String get comparePrevious;

  /// Button under the compare screen that shows the next photo; replaces swiping. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Next photo'**
  String get compareNext;

  /// Title of the error on the photo compare screen when a photo cannot be read. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Can’t open the photo'**
  String get compareErrorTitle;

  /// One sentence under the error title on the photo compare screen. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'The file may have been deleted or damaged.'**
  String get compareErrorBody;

  /// Button on the photo compare error that goes back. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get compareBack;

  /// Line under a photo: pixel size, file size and time of day. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'{width} × {height} · {size} · {when}'**
  String compareInfoTime(int width, int height, String size, DateTime when);

  /// Line under a photo: pixel size, file size and date. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'{width} × {height} · {size} · {when}'**
  String compareInfoDate(int width, int height, String size, DateTime when);

  /// Number of photos in a group, in the app bar title of the group screen after the group type. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo} other{{count} photos}}'**
  String groupScreenPhotos(int count);

  /// App bar title of the group screen while it loads or when the group is gone. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo group'**
  String get groupFallbackTitle;

  /// Text button under a photo in a group: make this photo the one that stays. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep this photo'**
  String get groupKeepThis;

  /// Screen-reader label of the checkbox of a photo in a group. {position} counts from 1. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Select photo {position}'**
  String groupSelectPhoto(int position);

  /// Screen-reader label of a photo in a group; tapping opens it. {state}: kept is the photo that stays. {position} counts from 1. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{state, select, kept{View photo {position}, kept} other{View photo {position}}}'**
  String groupPhotoLabel(int position, String state);

  /// Line under a photo in a group: date, time and file size. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{date} {time} · {size}'**
  String groupPhotoInfo(DateTime date, DateTime time, String size);

  /// Line under a photo in a group: date, time, file size and folder name. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{date} {time} · {size} · {folder}'**
  String groupPhotoInfoFolder(
    DateTime date,
    DateTime time,
    String size,
    String folder,
  );

  /// Title when the group opened no longer exists. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'This group is gone'**
  String get groupEmptyTitle;

  /// Body under the title when the group no longer exists. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'The photos were deleted or changed elsewhere.'**
  String get groupEmptyBody;

  /// Button on the empty group screen that goes back to the scan results. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Back to results'**
  String get groupEmptyButton;

  /// Title when the group could not be read. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Can’t read this group'**
  String get groupErrorTitle;

  /// Body under the title when the group could not be read; says nothing was deleted. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Nothing was deleted.'**
  String get groupErrorBody;

  /// Outlined button under the compare screen: make the lower photo the kept one, replacing the upper. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep the lower photo instead'**
  String get compareKeepLower;

  /// Title of the cleanup result screen after {count} items went to the trash. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Moved {count} item to the trash} other{Moved {count} items to the trash}}'**
  String cleanupTrashedTitle(int count);

  /// Line under the title of the cleanup result screen: items in the trash still use space, so the phone has no more free space until the trash is emptied or the system removes them after at most 30 days. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'No space is freed until you empty the trash, or after 30 days at most.'**
  String get cleanupTrashedBody;

  /// Title of the cleanup result screen when some items could not be moved: {done} moved, {left} still in place. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{done, plural, one{Moved {done} item, } other{Moved {done} items, }}{left, plural, one{{left} left} other{{left} left}}'**
  String cleanupPartialTitle(int done, int left);

  /// Line under the title when {count} items could not be moved to the trash; they were not touched. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item could not be moved and is still where it was.} other{{count} items could not be moved and are still where they were.}}'**
  String cleanupPartialBody(int count);

  /// Label under a size on the cleanup result screen: space freed at once. Moving to the trash frees nothing, so it reads 0 MB there. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Freed now'**
  String get cleanupFreedNow;

  /// Label under a size on the cleanup result screen: space the moved items still take in the trash. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Held in the trash'**
  String get cleanupHeldInTrash;

  /// Text button on the cleanup result screen: opens the Trash tab. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Empty the trash'**
  String get cleanupEmptyTrashButton;

  /// Button on the cleanup result screen: puts back the items just moved to the trash. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get cleanupUndoButton;

  /// Button on the cleanup result screen: tries again to move or delete the {count} items that could not be. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Retry {count} item} other{Retry {count} items}}'**
  String cleanupRetryButton(int count);

  /// Main button at the bottom of the cleanup result screen: back to Home. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get cleanupDoneButton;

  /// Shown with a progress bar while items are being moved to the trash. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Moving to the trash'**
  String get cleanupTrashing;

  /// Short message at the bottom of the scan result or group screen when moving to the trash failed before anything moved. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Nothing was moved to the trash. Try again.'**
  String get cleanupTrashFailed;

  /// Title of the cleanup result screen after {count} items were deleted for good, not moved to the trash. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Deleted {count} item permanently} other{Deleted {count} items permanently}}'**
  String cleanupDeletedTitle(int count);

  /// Line under the title of the cleanup result screen after a permanent delete: the phone's free space, read again from the system, out of its total. Both are already formatted with their unit, e.g. "10.0 GB" and "128 GB". Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'{free} free of {total}.'**
  String cleanupDeletedFree(String free, String total);

  /// Title of the cleanup result screen, and short message at the bottom of the Trash tab, when some items could not be deleted permanently: {done} deleted, {left} still in place. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{done, plural, one{Deleted {done} item, } other{Deleted {done} items, }}{left, plural, one{{left} left} other{{left} left}}'**
  String cleanupDeletePartialTitle(int done, int left);

  /// Line under the title when {count} items could not be deleted permanently; they were not touched. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item could not be deleted and is still where it was.} other{{count} items could not be deleted and are still where they were.}}'**
  String cleanupDeletePartialBody(int count);

  /// Shown with a progress bar while items are being deleted permanently. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Deleting'**
  String get cleanupDeleting;

  /// Short message at the bottom of the scan result or group screen when a permanent delete failed. Some items may already be gone, so it does not say nothing was deleted; a new scan shows what is left. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while deleting. Scan again to update the list.'**
  String get cleanupDeleteFailed;

  /// Shown with a progress bar while items are being restored from the trash. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Restoring'**
  String get cleanupRestoring;

  /// Short message at the bottom of the scan result screen after an undo, or of the Trash tab after a restore, brought {count} items back from the trash. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Restored {count} item} other{Restored {count} items}}'**
  String cleanupRestored(int count);

  /// Short message at the bottom of the scan result screen after an undo, or of the Trash tab after a restore, when some items stayed in the trash: {done} restored, {left} still in the trash. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'{done, plural, one{Restored {done} item, } other{Restored {done} items, }}{left, plural, one{{left} still in the trash} other{{left} still in the trash}}'**
  String cleanupRestorePartial(int done, int left);

  /// Short message on the cleanup result screen when an undo, or on the Trash tab when a restore, failed before anything came back from the trash. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t restore. The items are still in the trash.'**
  String get cleanupRestoreFailed;

  /// Line under the big size at the top of the Trash tab: that size is held in the system trash and still uses space until the system deletes it permanently, after at most 30 days. Starts lowercase because it reads on from the size. Wraps. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'held in the trash, still taking up space. The system deletes it permanently after 30 days at most.'**
  String get trashHeldNote;

  /// Button on the Trash tab, and title of the screen it opens: the list of past cleanups. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Cleanup history'**
  String get historyTitle;

  /// Second line of an item on the Trash tab: its size, already formatted with its unit (e.g. "6.2 MB"), and the whole days left before the system deletes it permanently. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{size} · {days, plural, one{{days} day left} other{{days} days left}}'**
  String trashItemDetails(String size, int days);

  /// Name shown for a photo in the Trash tab when the system gives no file name. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get trashItemPhoto;

  /// Name shown for a video in the Trash tab when the system gives no file name. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get trashItemVideo;

  /// Title of the empty state of the Trash tab. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'The trash is empty'**
  String get trashEmptyTitle;

  /// Sentence under the title of the empty Trash tab: items moved to the trash can be restored for 30 days. Wraps, centered. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Items you move here can be restored for 30 days.'**
  String get trashEmptyBody;

  /// Title of the error state of the Trash tab when the trash could not be read. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t read the trash'**
  String get trashErrorTitle;

  /// Sentence under the error title on the Trash tab: reading failed and nothing was changed. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Nothing has changed.'**
  String get trashErrorBody;

  /// Title of the Trash tab while photo and video access is not allowed: without it the system shows none of the trash. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo and video access is off'**
  String get trashNoAccessTitle;

  /// Sentence under that title: allowing access shows what the trash holds and how much space it takes. An Allow access button follows. Wraps, centered. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access to see what is in the trash and how much space it holds.'**
  String get trashNoAccessBody;

  /// App bar title of the photo, video or audio list: the category name and the total size of the whole list, already formatted (e.g. "38.7 GB"). Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'{name} · {size}'**
  String categoryTitle(String name, String size);

  /// Line above the photo or video list: the order of the list. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Sorted by size, largest first.'**
  String get categorySortNote;

  /// Second line of an item in the photo or video list: its size, already formatted with its unit (e.g. "2.4 GB"), and its date, already formatted for the locale. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{size} · {date}'**
  String categoryItemDetails(String size, String date);

  /// Spoken label of the checkbox at the end of a row in the photo or video list; {name} is the file name. Not shown. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Select {name}'**
  String categorySelectItem(String name);

  /// Title of the photo list when the phone has no photo. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'No photos yet'**
  String get categoryEmptyPhotosTitle;

  /// Sentence under that title. Wraps, centered. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Photos on this phone will show up here.'**
  String get categoryEmptyPhotosBody;

  /// Title of the video list when the phone has no video. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'No videos yet'**
  String get categoryEmptyVideosTitle;

  /// Sentence under that title. Wraps, centered. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Videos on this phone will show up here.'**
  String get categoryEmptyVideosBody;

  /// Title of the error state of the photo or video list when it could not be read. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t read the list'**
  String get categoryErrorTitle;

  /// Sentence under that title. A Try again button follows. Wraps, centered. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Try again in a moment.'**
  String get categoryErrorBody;

  /// Line at the end of the photo or video list when the next part could not be read; a Try again button follows. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load more'**
  String get categoryMoreFailed;

  /// Short message at the bottom of the screen when a tap on a video or audio file found no app to play it. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'No app can open this file.'**
  String get categoryOpenFailed;

  /// Sentence under the title of the photo or video list while photo and video access is not allowed. An Allow access button follows. Wraps, centered. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow access to list your photos and videos by size.'**
  String get categoryNoAccessBody;

  /// Title of the audio list while audio access is not allowed. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Audio access is off'**
  String get categoryAudioNoAccessTitle;

  /// Sentence under that title. An Allow access button follows. Wraps, centered. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Used only for this list. The rest of the app works as usual.'**
  String get categoryAudioNoAccessBody;

  /// Title of the audio list when the phone has no audio file. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'No audio files yet'**
  String get categoryEmptyAudioTitle;

  /// Sentence under that title. Wraps, centered. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Audio files on this phone will show up here.'**
  String get categoryEmptyAudioBody;

  /// Name shown for an audio file in the audio list when it has no file name. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Audio file'**
  String get categoryItemAudio;

  /// Row with a checkbox above the list on the Trash tab: selects every item in the trash, or clears the selection once all are selected. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get trashSelectAll;

  /// Total line of the bar at the bottom of the Trash tab: how many items in the trash are selected and the space they take, {size} already formatted. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item selected} other{{count} items selected}} · {size}'**
  String trashSelected(int count, String size);

  /// Screen-reader label of the selection bar on the Trash tab. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Selected items'**
  String get trashBarLabel;

  /// Main button of the selection bar on the Trash tab: moves the selected items out of the trash, back to where they were. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get trashRestoreButton;

  /// Button of the compact selection bar on the Trash tab for very large text; it opens a sheet with the two actions, delete for good and restore. Wraps. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Delete or restore'**
  String get trashActionsButton;

  /// Short message at the bottom of the Trash tab after {count} items were deleted for good from the trash, and the space that freed, {size} already formatted. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Deleted {count} item permanently} other{Deleted {count} items permanently}} · freed {size}'**
  String trashDeleted(int count, String size);

  /// Short message at the bottom of the Trash tab when deleting for good failed. It must not say that nothing was deleted: some items may be gone, so the list was read again from the system. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete. The list has been read again.'**
  String get trashDeleteFailed;

  /// Line under the big freed size on the cleanup history screen: only permanent deletes count, moving to the trash does not. Starts lowercase because it reads on from the size. Wraps. Max 90 characters.
  ///
  /// In en, this message translates to:
  /// **'freed by deleting for good. Moving to the trash is not counted.'**
  String get historyFreedNote;

  /// Second line of a trash or restore entry on the cleanup history screen: its date, already formatted, and its size, already formatted with its unit. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{date} · {size}'**
  String historyDetails(String date, String size);

  /// Second line of a permanent-delete entry on the cleanup history screen: its date, already formatted, and the size it freed, already formatted with its unit. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{date} · freed {size}'**
  String historyDetailsFreed(String date, String size);

  /// Title of the cleanup history screen when nothing has been cleaned yet. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'No cleanups yet'**
  String get historyEmptyTitle;

  /// Sentence under the empty title of the cleanup history screen. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Every delete or restore is recorded here.'**
  String get historyEmptyBody;

  /// Title of the error state of the cleanup history screen when the log could not be read. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t read the history'**
  String get historyErrorTitle;

  /// Sentence under the error title of the cleanup history screen: reading failed and the photos are safe. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Your photos are not affected.'**
  String get historyErrorBody;

  /// Notice on the settings screen when the privacy policy cannot open because the phone has no network; a Try again button sits under it. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'No network, so the privacy policy can’t open yet.'**
  String get settingsPolicyOffline;

  /// Settings row that opens Google's ad consent form (UMP privacy options); shown only to users in regions that require it. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy choices'**
  String get settingsAdChoices;

  /// Notice on the settings screen when the ad privacy choices cannot open because the phone has no network; a Try again button sits under it. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'No network, so ad privacy choices can’t open yet.'**
  String get settingsAdChoicesOffline;

  /// Settings row, and title of the screen it opens, where the user picks the app language. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// First choice on the language screen, and the settings row subtitle while it is picked: the app follows the phone language. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// Settings row that opens an email to report a wrong or awkward translation. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Report a translation error'**
  String get translationReportTitle;

  /// Subject of the email the translation report row opens. Keep the app name KeepSift untranslated. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'KeepSift translation error'**
  String get translationReportSubject;

  /// Body of the email the translation report row opens: labels the user fills in, then the app language tag and version filled in by the app. Keep the line breaks and the --- line. Opens in the email app; no length limit.
  ///
  /// In en, this message translates to:
  /// **'Screen:\n\nText that is wrong:\n\nBetter text:\n\n---\nApp language: {language}\nApp version: {version}'**
  String translationReportBody(String language, String version);

  /// Title of the Pro screen and the Pro row in settings. Keep the app name KeepSift untranslated. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'KeepSift Pro'**
  String get proTitle;

  /// Line under the title of the Pro screen: Pro is a single purchase, not a subscription. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'One purchase, no subscription.'**
  String get proTagline;

  /// Header of the first column of the Free/Pro table. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Feature'**
  String get proColFeature;

  /// Header of the Free column of the Free/Pro table. Plan name, kept as Free in every language. Max 12 characters.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get proColFree;

  /// Header of the Pro column of the Free/Pro table. Plan name, kept as Pro in every language. Max 12 characters.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get proColPro;

  /// Screen-reader label of the check mark in a table cell: the plan includes the feature. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get proIncluded;

  /// Row of the Free/Pro table: storage analysis, the What-if preview and the reasons. Max 45 characters.
  ///
  /// In en, this message translates to:
  /// **'Storage analysis, What-if, reasons'**
  String get proFeatureAnalysis;

  /// Row of the Free/Pro table: duplicate photos and burst photos. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Duplicate and burst photos'**
  String get proFeatureDuplicates;

  /// Row of the Free/Pro table: similar photos found across the whole library. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Similar photos across your library'**
  String get proFeatureSimilar;

  /// Row of the Free/Pro table: advertising. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get proFeatureAds;

  /// Screen-reader label of a dash in the Free column of the Free/Pro table: the feature is not in Free. Never shown. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get proNotIncluded;

  /// Cell of the Ads row under Free: the plan shows ads. Max 12 characters.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get proAdsFree;

  /// Cell of the Ads row under Pro: the plan shows no ads. Max 12 characters.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get proAdsPro;

  /// Button that buys Pro once. The price comes from Google Play with its currency, e.g. "$4.99". Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Buy once · {price}'**
  String proBuyButton(String price);

  /// Label of the disabled buy button while the price loads. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Getting price…'**
  String get proPriceLoading;

  /// Banner on the Pro screen when Google Play gave no price, offline or otherwise. Followed by a Try again button. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t get the price. Check your network connection.'**
  String get proPriceError;

  /// Banner on the Pro screen while the purchase waits for Google Play to confirm it. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Purchase pending. Pro unlocks when Google Play confirms.'**
  String get proPending;

  /// Banner or message after Restore purchase when Google Play holds no Pro purchase for the account. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'No purchase found on this account.'**
  String get proNotFound;

  /// Banner or message after Restore purchase when Google Play did not answer. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t reach Google Play. Try again.'**
  String get proRestoreFailed;

  /// Banner on the Pro screen when the purchase failed for a reason other than the user canceling. Followed by a Try again button. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t complete the purchase. Try again.'**
  String get proBuyFailed;

  /// Heading of the Pro screen once Pro is unlocked. Keep the app name KeepSift untranslated. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'KeepSift Pro is on'**
  String get proSuccessTitle;

  /// Line under the heading once Pro is unlocked: ads are off. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Ads are off.'**
  String get proSuccessBody;

  /// Button that closes the Pro screen once Pro is unlocked. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get proContinue;

  /// Text button, and settings row, that asks Google Play for earlier purchases. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Restore purchase'**
  String get proRestoreButton;

  /// Screen-reader label of the button that closes the Pro screen. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get proClose;

  /// Subtitle of the Pro row in settings while Pro is not bought. Max 45 characters.
  ///
  /// In en, this message translates to:
  /// **'No ads, one-time purchase'**
  String get settingsProSubtitle;

  /// Subtitle of the Pro row in settings once Pro is unlocked. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Unlocked. No ads.'**
  String get settingsProOwned;

  /// Subtitle of the Pro row in settings while the purchase waits for Google Play. Max 45 characters.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Google Play to confirm'**
  String get settingsProPending;

  /// Message after Restore purchase found the Pro purchase. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Pro restored'**
  String get proRestoredSnack;

  /// Title of the settings row, and of its slider, that sets how alike two photos must look to group as similar. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Similar photo sensitivity'**
  String get settingsSensitivityTitle;

  /// Subtitle of the sensitivity row in settings: the stricter setting groups fewer photos by mistake. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Stricter means fewer mistakes.'**
  String get settingsSensitivityBody;

  /// Screen-reader label of the sensitivity slider in settings. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Sensitivity'**
  String get settingsSensitivityLabel;

  /// Subtitle of the sensitivity row in settings while Pro is not bought; the row opens the Pro screen. Not translated. Max 10 characters.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get settingsSensitivityPro;

  /// Title of the compression screen and label of the button that starts it with nothing picked. Max 24 characters.
  ///
  /// In en, this message translates to:
  /// **'Compress photos'**
  String get compressTitle;

  /// Screen-reader label of the three-way level switch on the compression screen. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Compression level'**
  String get compressLevelLabel;

  /// First level of the compression switch: keeps the full resolution. One word. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Safe'**
  String get compressLevelSafe;

  /// Second level of the compression switch: moderate. One word. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get compressLevelBalanced;

  /// Third level of the compression switch: smallest files. One word. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get compressLevelMax;

  /// Sentence under the switch while Safe is chosen. Never promise the shooting location. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Keeps the full resolution, the date and the details of each photo.'**
  String get compressDescSafe;

  /// Sentence under the switch while Balanced is chosen. Never promise the shooting location. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Reduces the size moderately and keeps the date and the details of each photo.'**
  String get compressDescBalanced;

  /// Sentence under the switch while Maximum is chosen. Never promise the shooting location. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Makes the smallest files and keeps the date and the details of each photo. Fine detail may soften.'**
  String get compressDescMax;

  /// Screen-reader label of the two filter chips on the compression screen. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Compression status'**
  String get compressFilterLabel;

  /// Filter chip: photos that can still be compressed. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Not compressed'**
  String get compressFilterNot;

  /// Filter chip: photos already compressed. Max 20 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressed'**
  String get compressFilterDone;

  /// Sentence under the filter chips while Compressed is chosen. Wraps. Max 90 characters.
  ///
  /// In en, this message translates to:
  /// **'Includes compressed originals and their copies. They cannot be compressed again.'**
  String get compressDoneNote;

  /// Small label on the corner of a photo that was compressed or is a compressed copy. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressed'**
  String get compressBadge;

  /// Screen-reader label of a compressed photo in the grid, which cannot be picked. {position} counts from 1. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo {position}, compressed'**
  String compressPhotoDone(int position);

  /// Estimate under the photo grid: the size of the picked photos now and after compression, both already formatted. Keep the arrow. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{before} → about {after}'**
  String compressEstimate(String before, String after);

  /// Reassurance under the estimate: compression writes new copies. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Your original photos stay untouched.'**
  String get compressKept;

  /// Hint at the bottom while no photo is picked. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Pick photos to see the estimate.'**
  String get compressPick;

  /// Status at the bottom while the savings are being estimated. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressing a few photos to estimate…'**
  String get compressEstimating;

  /// Message of the banner when the estimate failed; a Try again button follows. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Could not estimate the savings.'**
  String get compressEstimateFailed;

  /// Button that starts compression, with how many photos are picked. Max 28 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Compress {count} photo} other{Compress {count} photos}}'**
  String compressButton(int count);

  /// Note at the bottom while a scan runs and the compress button is off. Wraps. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'A scan is running. You can compress when it ends.'**
  String get compressScanning;

  /// Banner when the location permission is missing; an Allow button follows. Wraps. Max 120 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressed copies will not keep where the photo was taken, because reading the location in photos is not allowed.'**
  String get compressNoLocation;

  /// Button of the banner about the missing location permission. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get compressAllow;

  /// Title when no photo can be compressed. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'No photos to compress'**
  String get compressEmptyTitle;

  /// Sentence under the title when no photo can be compressed. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Your photos are already small, or access is not allowed.'**
  String get compressEmptyBody;

  /// Title when every photo that qualifies was compressed. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'No photos left to compress'**
  String get compressAllDoneTitle;

  /// Sentence under the title when every photo was compressed; the Compressed filter holds them. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressed photos are under Compressed.'**
  String get compressAllDoneBody;

  /// Button that opens the Compressed filter. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'View compressed photos'**
  String get compressViewDone;

  /// Title when the list of photos failed to load. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Could not read your photos'**
  String get compressErrorTitle;

  /// Sentence under the error title. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'No file was created or deleted.'**
  String get compressErrorBody;

  /// Message when compression cannot start because a scan runs. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'A scan is running. Try again when it ends.'**
  String get compressBusy;

  /// Message when compression could not start. Max 60 characters.
  ///
  /// In en, this message translates to:
  /// **'Could not start compressing. Try again.'**
  String get compressStartFailed;

  /// App bar title of the compression progress screen. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressing'**
  String get compressRunTitle;

  /// Photos compressed out of the total, e.g. "7 / 18". Numbers are formatted by locale. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total}'**
  String compressProgress(int done, int total);

  /// Heading on the compression progress screen before the first photo is counted. Max 30 characters.
  ///
  /// In en, this message translates to:
  /// **'Getting ready'**
  String get compressPreparing;

  /// Screen-reader label of the progress bar on the compression progress screen. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Compression progress'**
  String get compressProgressLabel;

  /// Title of the compression result when every photo was compressed. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Made {count} compressed copy} other{Made {count} compressed copies}}'**
  String compressResultDone(int count);

  /// Sentence under the result title: where the copies are. Keep Pictures/KeepSift as is. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Saved in Pictures/KeepSift.'**
  String get compressResultSavedIn;

  /// Title of the compression result when some photos were skipped: {done} compressed, {skipped} not. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{done, plural, one{Compressed {done} photo, } other{Compressed {done} photos, }}{skipped, plural, one{{skipped} skipped} other{{skipped} skipped}}'**
  String compressResultPartial(int done, int skipped);

  /// Sentence under the result title: photos skipped because they could not be read. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo could not be read.} other{{count} photos could not be read.}}'**
  String compressResultUnreadable(int count);

  /// Sentence under the result title: photos skipped because a copy would not be smaller. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} photo is already small enough; compressing saves nothing more.} other{{count} photos are already small enough; compressing saves nothing more.}}'**
  String compressResultNoGain(int count);

  /// Title of the compression result after a cancel or an error, with the copies made. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Stopped after {count} photo} other{Stopped after {count} photos}}'**
  String compressResultStopped(int count);

  /// Title of the compression result when the phone ran out of space, with the copies made. Wraps. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Out of space after {count} photo} other{Out of space after {count} photos}}'**
  String compressResultNoSpace(int count);

  /// Sentence under the result title after a stop: the compressed copies already made stay. Wraps. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{The copy made is kept.} other{The {count} copies made are kept.}}'**
  String compressResultKept(int count);

  /// Sentence under the result title when space ran out: how to get space back. Wraps. Max 90 characters.
  ///
  /// In en, this message translates to:
  /// **'Move the originals to the trash, then delete them for good to make room.'**
  String get compressResultNoSpaceHint;

  /// Sentence under the result title: why compression stopped. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo access was lost.'**
  String get compressResultNoAccess;

  /// Sentence under the result title: why compression stopped. Max 50 characters.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while compressing.'**
  String get compressResultFailed;

  /// Label under the total size of the original photos, which compression did not change. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'Originals, untouched'**
  String get compressResultOriginals;

  /// Label under the total size of the compressed copies just made. Max 25 characters.
  ///
  /// In en, this message translates to:
  /// **'New copies'**
  String get compressResultCopies;

  /// Note under the two sizes: the copies take extra space until the originals are deleted. Wraps. Max 110 characters.
  ///
  /// In en, this message translates to:
  /// **'Your phone now uses {size} more. Space goes down only once the originals are deleted for good.'**
  String compressResultExtra(String size);

  /// Button that moves the originals of the compressed copies to the system trash. Wraps. Max 32 characters.
  ///
  /// In en, this message translates to:
  /// **'Move originals to trash'**
  String get compressTrashOriginalsButton;

  /// Main button of the compression result: keep the originals and leave. Max 28 characters.
  ///
  /// In en, this message translates to:
  /// **'Keep originals'**
  String get compressKeepOriginalsButton;

  /// Message when no original can go to the trash because its copy is missing or changed. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'The compressed copies are gone or changed, so the originals stay.'**
  String get compressCopiesGone;

  /// Title when compression stopped for lack of space before any copy was made. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Not enough space for the copies'**
  String get compressNoSpaceTitle;

  /// Sentence under the no-space title. Wraps. Max 80 characters.
  ///
  /// In en, this message translates to:
  /// **'Your originals are untouched. Free up some space, then try again.'**
  String get compressNoSpaceBody;

  /// Title when compression failed before any copy was made. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Could not compress the photos'**
  String get compressFailedTitle;

  /// Sentence under the failure title. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Your originals are untouched. No copy was made.'**
  String get compressFailedBody;

  /// Sentence under the failure title when photo access was lost; an Allow access again button follows. Wraps. Max 70 characters.
  ///
  /// In en, this message translates to:
  /// **'Photo access was lost. Your originals are untouched.'**
  String get compressNoAccessBody;

  /// Title when no copy was made because none would be smaller. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Photos are already small enough'**
  String get compressAllSmallTitle;

  /// Sentence under the title when every photo was already small enough. Wraps. Max 100 characters.
  ///
  /// In en, this message translates to:
  /// **'Compressing them would not save space, so no copy was made. Your originals are untouched.'**
  String get compressAllSmallBody;

  /// Heading of the card of tools on the home screen. Max 14 characters.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get homeToolsTitle;

  /// Row of the Free/Pro table: compression of photos. Max 40 characters.
  ///
  /// In en, this message translates to:
  /// **'Compress photos to save space'**
  String get proFeatureCompress;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'nl',
    'pl',
    'pt',
    'ru',
    'th',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script+country codes are specified.
  switch (locale.toString()) {
    case 'zh_Hant_TW':
      return AppLocalizationsZhHantTw();
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'XA':
            return AppLocalizationsEnXa();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
