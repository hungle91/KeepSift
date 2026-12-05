// Bridge definition (SYSTEM_DESIGN §4). Regenerate:
//   dart run pigeon --input pigeons/core_api.dart
import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/data/core_api.g.dart',
    kotlinOut: 'android/app/src/main/kotlin/com/xocami/keepsift/core/CoreApi.g.kt',
    kotlinOptions: KotlinOptions(package: 'com.xocami.keepsift.core'),
    dartPackageName: 'keepsift',
  ),
)
/// Both modes include exact matching (§5.3).
enum ScanMode { standard, fullLibrary }

enum ScanStage { indexing, exactMatch, similarMatch, grouping }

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
    this.exact,
    this.memberIds,
    this.keepId,
    this.reasonCode,
    this.reasonParams,
    this.bytesReclaimable,
  );
  int groupId;
  bool exact;
  List<int> memberIds;
  int keepId;
  String reasonCode;
  Map<String, String> reasonParams;
  int bytesReclaimable;
}

sealed class ScanEvent {}

class ScanProgress extends ScanEvent {
  ScanProgress(this.stage, this.done, this.total);
  ScanStage stage;
  int done;
  int total;
}

class ScanResult extends ScanEvent {
  ScanResult(this.groups, this.bytesReclaimable, this.skippedCount);
  List<DupGroup> groups;
  int bytesReclaimable;
  int skippedCount;
}

@HostApi()
abstract class CoreHostApi {
  @async
  StorageSummary getStorageSummary();

  void startScan(ScanMode mode);

  void cancelScan();

  /// False when the user dismisses the system confirmation dialog.
  @async
  bool trash(List<int> mediaIds);

  @async
  bool restore(List<int> mediaIds);

  @async
  bool deletePermanently(List<int> mediaIds);
}

@EventChannelApi()
abstract class CoreEventApi {
  ScanEvent scanEvents();
}
