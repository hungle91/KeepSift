// Bridge definition (SYSTEM_DESIGN §4). Regenerate:
//   dart run pigeon --input pigeons/core_api.dart
import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/data/core_api.g.dart',
    kotlinOut:
        'android/app/src/main/kotlin/com/xocami/keepsift/core/CoreApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.xocami.keepsift.core'),
    dartPackageName: 'keepsift',
  ),
)
/// Both modes include exact matching (§5.3).
enum ScanMode { standard, fullLibrary }

/// The stages of a scan, as S03 lists them (§5.3): a standard scan runs `indexing`,
/// `quickHash`, `fullHash`, `burst`; a full-library scan `indexing`, `quickHash`,
/// `fullHash`, `analyze`, `compare`.
enum ScanStage { indexing, quickHash, fullHash, burst, analyze, compare }

enum GroupType { exact, burst, similar }

/// [noAccess]: photo and video access is missing, so the index was left as it was (§5.1).
enum ScanFailure { noAccess, failed }

class StorageSummary {
  StorageSummary(
    this.totalBytes,
    this.freeBytes,
    this.imageBytes,
    this.videoBytes,
    this.audioBytes,
  );
  int totalBytes;
  int freeBytes;
  int imageBytes;
  int videoBytes;

  /// Null until the user grants audio access.
  int? audioBytes;
}

class DupGroup {
  DupGroup(
    this.groupId,
    this.type,
    this.memberIds,
    this.keepId,
    this.reasonCode,
    this.reasonParams,
    this.bytesReclaimable,
  );
  int groupId;
  GroupType type;
  List<int> memberIds;
  int keepId;
  String reasonCode;
  Map<String, String> reasonParams;
  int bytesReclaimable;
}

/// A photo as the index shows it now. [uri] is the `content://` address, for the viewer
/// and the system dialogs; Dart cannot draw it, so it asks [CoreHostApi.thumbnail].
class MediaItem {
  MediaItem(
    this.id,
    this.uri,
    this.sizeBytes,
    this.dateMillis,
    this.folder,
    this.width,
    this.height,
  );
  int id;
  String uri;
  int sizeBytes;

  /// When the photo was taken; the file's modified time if it has no taken time.
  int dateMillis;

  /// Null when MediaStore has no folder name.
  String? folder;
  int width;
  int height;
}

enum CategoryKind { image, video, audio }

/// A row of S07. [name] is null when MediaStore has none.
class CategoryItem {
  CategoryItem(this.media, this.name);
  MediaItem media;
  String? name;
}

/// One page of a category, largest first. [totalCount] and [totalBytes] cover
/// the whole category as MediaStore shows it to this app, and come with the
/// first page only.
class CategoryPage {
  CategoryPage(this.items, this.totalCount, this.totalBytes);
  List<CategoryItem> items;
  int? totalCount;
  int? totalBytes;
}

/// A photo, video or audio file in the system trash, as far as this app can
/// read it (§5.4).
class TrashItem {
  TrashItem(this.id, this.kind, this.sizeBytes, this.expiresAtMillis, this.name);
  int id;
  CategoryKind kind;
  int sizeBytes;

  /// When the system deletes it; null when MediaStore does not say.
  int? expiresAtMillis;

  /// The file name without the trash prefix; null when MediaStore has none.
  String? name;
}

/// What one system dialog did (§5.4). An id the system no longer had, or had
/// already moved, is in neither list.
class CleanupOutcome {
  CleanupOutcome(this.doneIds, this.failedIds, this.doneBytes);
  List<int> doneIds;

  /// Still where they were after the user agreed.
  List<int> failedIds;
  int doneBytes;
}

enum CleanupKind { trash, deletePermanently, restore }

/// One confirmed cleanup from `cleanup_log` (§6). [bytes] is what MediaStore
/// reported before the dialog.
class CleanupEntry {
  CleanupEntry(this.tsMillis, this.kind, this.count, this.bytes);
  int tsMillis;
  CleanupKind kind;
  int count;
  int bytes;
}

/// [freedBytes] sums only the permanent deletes: a trashed file still takes space.
class CleanupHistory {
  CleanupHistory(this.freedBytes, this.entries);
  int freedBytes;

  /// Newest first.
  List<CleanupEntry> entries;
}

/// Each scan ends with exactly one [ScanResult], [ScanCancelled] or [ScanFailed].
sealed class ScanEvent {}

class ScanProgress extends ScanEvent {
  ScanProgress(this.mode, this.stage, this.done, this.total);

  /// The mode of the running scan, which decides the stages S03 lists.
  ScanMode mode;
  ScanStage stage;
  int done;
  int total;
}

/// [groups] sorted by [DupGroup.bytesReclaimable], largest first; no item is in two groups.
class ScanResult extends ScanEvent {
  ScanResult(
    this.groups,
    this.bytesReclaimable,
    this.scannedCount,
    this.skippedCount,
  );
  List<DupGroup> groups;
  int bytesReclaimable;

  /// Photos in the index when the scan ran.
  int scannedCount;
  int skippedCount;
}

class ScanCancelled extends ScanEvent {}

class ScanFailed extends ScanEvent {
  ScanFailed(this.reason);
  ScanFailure reason;
}

/// The three compression levels of S12 (§5.5).
enum CompressLevel { safe, balanced, max }

/// Why a compression stopped. [noSpace]: less free space than the next photo
/// needs, or a write ran out of it. [noAccess]: photo access is gone.
enum CompressStop { completed, cancelled, noSpace, noAccess, failed }

/// Photos S12 may compress, largest first. Continue after ([afterSize],
/// [afterId]); both are null once there is nothing more. [items] can be
/// shorter than asked, as motion photos are left out after the query.
class CompressPage {
  CompressPage(this.items, this.afterSize, this.afterId);
  List<MediaItem> items;
  int? afterSize;
  int? afterId;
}

/// [bytesAfter] is a guess from a few sample photos (§5.5).
class CompressEstimate {
  CompressEstimate(this.bytesBefore, this.bytesAfter);
  int bytesBefore;
  int bytesAfter;
}

/// An original and the compressed copy made from it, as MediaStore showed
/// them once the copy was written. Dates are in seconds, as MediaStore keeps them.
class CompressedPair {
  CompressedPair(
    this.originalId,
    this.originalSize,
    this.originalDateModified,
    this.copyId,
    this.copySize,
    this.copyDateModified,
  );
  int originalId;
  int originalSize;
  int originalDateModified;
  int copyId;
  int copySize;
  int copyDateModified;
}

/// Each compression ends with exactly one [CompressFinished].
sealed class CompressEvent {}

class CompressProgress extends CompressEvent {
  CompressProgress(this.done, this.total);
  int done;
  int total;
}

/// [pairs] are kept whatever [stop] is. [noGain]: copies not smaller than
/// 90% of their original, so not written. [unreadable]: photos gone or not
/// readable.
class CompressFinished extends CompressEvent {
  CompressFinished(this.pairs, this.noGain, this.unreadable, this.stop);
  List<CompressedPair> pairs;
  int noGain;
  int unreadable;
  CompressStop stop;
}

@HostApi()
abstract class CoreHostApi {
  @async
  StorageSummary getStorageSummary();

  /// Throws `busy` while the previous scan has not stopped, or while a
  /// compression runs. [maxHamming] is T of SYSTEM_DESIGN §5.3; native keeps it between 4 and 6.
  void startScan(ScanMode mode, int maxHamming);

  /// Returns at once; the scan ends with [ScanCancelled].
  void cancelScan();

  /// True once after a tap on the scan notification (N01), and only while the
  /// scan still runs, so its end event is still to come.
  bool takeOpenScanRequest();

  /// The last finished scan, or null if none has finished. Groups with a
  /// member gone from the index are left out.
  @async
  ScanResult? lastResult();

  /// The indexed photos among [ids], in no fixed order; an id no longer in the index is left out.
  @async
  List<MediaItem> mediaItems(List<int> ids);

  /// Up to [limit] items of the category read from MediaStore, by size
  /// descending then id, after the item ([afterSize], [afterId]); the first
  /// page when both are null. Totals come with the first page only.
  @async
  CategoryPage categoryPage(
    CategoryKind kind,
    int? afterSize,
    int? afterId,
    int limit,
  );

  /// Opens the item in the system viewer or player; false when no app can.
  bool openMedia(int mediaId, CategoryKind kind);

  /// A JPEG of at most [size] px a side, or null when the system cannot make one.
  @async
  Uint8List? thumbnail(int mediaId, int size, bool video);

  /// One system dialog for at most 2000 ids; null when the user dismisses it.
  /// Opens no dialog when none of [mediaIds] is left to move. Drops the moved
  /// and the vanished ids from the stored result.
  @async
  CleanupOutcome? trash(List<int> mediaIds);

  /// Out of the trash, one system dialog for at most 2000 ids; null when the
  /// user dismisses it. Ids already out of the trash count as restored. Puts
  /// the restored ids back in the index, and their groups back in the stored
  /// result while no scan has finished since they were removed.
  @async
  CleanupOutcome? restore(List<int> mediaIds);

  @async
  CleanupOutcome? deletePermanently(List<int> mediaIds);

  /// The photos and videos in the system trash this app can read: all of them
  /// with photo and video access, else only those this app created.
  @async
  List<TrashItem> trashItems();

  @async
  CleanupHistory cleanupHistory();

  /// The language picked for this app as a BCP 47 tag, or null to follow the
  /// system (§16.2). Android 13+ keeps it; before 13, the app does.
  String? appLocale();

  /// Null follows the system.
  void setAppLocale(String? tag);

  /// `versionName (versionCode)`, for the translation report (§16.7).
  String appVersion();

  /// Up to [limit] JPEG photos of at least 300 KB, outside Pictures/KeepSift/
  /// and not motion photos, by size descending then id, after ([afterSize],
  /// [afterId]); the first page when both are null (§5.5).
  @async
  CompressPage compressCandidates(int? afterSize, int? afterId, int limit);

  /// Up to [limit] photos S12 lists as compressed, originals and copies alike,
  /// newest id first, after [afterId]; the first page when it is null. A page
  /// shorter than [limit] is the last (§5.5, §6).
  @async
  List<MediaItem> compressedItems(int? afterId, int limit);

  /// Before and after sizes of [ids] at [level], from a few of them compressed
  /// in memory. Throws `unreadable` when no sample can be read.
  @async
  CompressEstimate compressEstimate(List<int> ids, CompressLevel level);

  /// Throws `busy` while a compression or a scan runs. Progress and the end
  /// come through [CoreEventApi.compressEvents].
  void startCompress(List<int> ids, CompressLevel level);

  /// Returns at once; the run ends with [CompressFinished] and
  /// [CompressStop.cancelled].
  void cancelCompress();

  /// True once after a tap on the compression notification (N04), and only
  /// while the compression still runs.
  bool takeOpenCompressRequest();

  /// The originals of [pairs] that may go to the trash: the copy and the
  /// original are both still listed, neither pending nor trashed, with the
  /// size and date the run recorded (§5.5).
  @async
  List<int> compressedOriginals(List<CompressedPair> pairs);
}

/// [notRequired]: Android before 13, where notifications need no permission.
/// [permanentlyDenied]: the system no longer shows its dialog.
enum NotificationPermission { granted, denied, permanentlyDenied, notRequired }

/// [limited]: Android 14+, the user picked some photos only.
/// [permanentlyDenied]: the system no longer shows its dialog.
enum MediaPermission { granted, limited, denied, permanentlyDenied }

@HostApi()
abstract class PermissionHostApi {
  MediaPermission mediaPermission();

  /// Photos and videos; never audio (§9).
  @async
  MediaPermission requestMediaPermission();

  /// Whether only the app's settings page can still grant every photo and
  /// video: the system dialog is gone, or with limited access it offers only
  /// the photo picker.
  bool mediaNeedsSettings();

  /// Audio, asked for only when the user opens the audio category (§5.1);
  /// never [MediaPermission.limited].
  MediaPermission audioPermission();

  @async
  MediaPermission requestAudioPermission();

  NotificationPermission notificationPermission();

  @async
  NotificationPermission requestNotificationPermission();

  /// Reading the location kept in photos, so a compressed copy keeps it (§9);
  /// never [MediaPermission.limited].
  MediaPermission mediaLocationPermission();

  @async
  MediaPermission requestMediaLocationPermission();

  /// The system settings page of this app.
  void openAppSettings();
}

@EventChannelApi()
abstract class CoreEventApi {
  /// A new listener first gets the latest progress of a scan still running.
  ScanEvent scanEvents();

  /// A new listener first gets the latest progress of a compression still
  /// running, or the end of one that finished while no one listened.
  CompressEvent compressEvents();
}
