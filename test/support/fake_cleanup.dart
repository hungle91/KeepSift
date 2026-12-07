import 'package:keepsift/data/cleanup_repository.dart';
import 'package:keepsift/data/core_api.g.dart';

/// Every id moved.
CleanupOutcome moved(List<int> ids, {int bytesEach = 100}) => CleanupOutcome(
  doneIds: ids,
  failedIds: [],
  doneBytes: ids.length * bytesEach,
);

class FakeCleanupRepository implements CleanupRepository {
  /// One per call, in order: a [CleanupOutcome], null for a dismissed dialog,
  /// an [Exception] to throw, or a [Future] to await. Past the end, every id moves.
  final answers = <Object?>[];
  final calls = <List<int>>[];

  @override
  Future<CleanupOutcome?> trash(List<int> ids) async {
    calls.add(ids);
    final answer = calls.length <= answers.length
        ? answers[calls.length - 1]
        : moved(ids);
    if (answer is Exception) throw answer;
    if (answer is Future<CleanupOutcome?>) return answer;
    return answer as CleanupOutcome?;
  }
}
