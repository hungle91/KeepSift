import 'dart:async';

import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/scan_repository.dart';

ScanResult sampleResult({int skipped = 0}) => ScanResult(
  groups: [
    DupGroup(
      groupId: 1,
      type: GroupType.exact,
      memberIds: [1, 2],
      keepId: 1,
      reasonCode: 'earliest',
      reasonParams: {'count': '2', 'size': '3000000'},
      bytesReclaimable: 3000000,
    ),
  ],
  bytesReclaimable: 3000000,
  scannedCount: 120,
  skippedCount: skipped,
);

class FakeScanRepository implements ScanRepository {
  FakeScanRepository({this.stored});

  final _events = StreamController<ScanEvent>.broadcast();

  /// What [lastResult] returns; an [Exception] is thrown, a [Future] awaited.
  Object? stored;

  /// Thrown by [start] when set.
  Exception? startError;
  var starts = 0;
  var cancels = 0;

  /// What the next [takeOpenRequest] returns; it then reads false.
  var openRequest = false;

  void emit(ScanEvent event) => _events.add(event);

  @override
  Stream<ScanEvent> get events => _events.stream;

  @override
  Future<void> start() async {
    starts++;
    if (startError case final error?) throw error;
  }

  @override
  Future<void> cancel() async => cancels++;

  @override
  Future<bool> takeOpenRequest() async {
    final request = openRequest;
    openRequest = false;
    return request;
  }

  @override
  Future<ScanResult?> lastResult() async {
    final value = stored;
    if (value is Exception) throw value;
    if (value is Future<ScanResult?>) return value;
    return value as ScanResult?;
  }
}
