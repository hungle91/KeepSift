import 'package:keepsift/data/cleanup_repository.dart';
import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/logic/cleanup_view_model.dart';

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

  /// The action of each of [calls].
  final actions = <CleanupAction>[];

  @override
  Future<CleanupOutcome?> trash(List<int> ids) =>
      _answer(CleanupAction.trash, ids);

  @override
  Future<CleanupOutcome?> deletePermanently(List<int> ids) =>
      _answer(CleanupAction.deletePermanently, ids);

  /// What [trashItems] gives: a list, an [Exception] to throw, or a [Future].
  Object trashContents = <TrashItem>[];
  var trashReads = 0;

  @override
  Future<List<TrashItem>> trashItems() async {
    trashReads++;
    final answer = trashContents;
    if (answer is Exception) throw answer;
    if (answer is Future<List<TrashItem>>) return answer;
    return answer as List<TrashItem>;
  }

  /// As [answers], for [restore]. Past the end, every id comes back.
  final restoreAnswers = <Object?>[];
  final restoreCalls = <List<int>>[];

  @override
  Future<CleanupOutcome?> restore(List<int> ids) async {
    restoreCalls.add(ids);
    final answer = restoreCalls.length <= restoreAnswers.length
        ? restoreAnswers[restoreCalls.length - 1]
        : moved(ids);
    return _leaveTrash(answer);
  }

  /// A listed trash loses the ids an outcome took out of it.
  Future<CleanupOutcome?> _leaveTrash(Object? answer) async {
    if (answer is Exception) throw answer;
    final outcome = answer is Future<CleanupOutcome?>
        ? await answer
        : answer as CleanupOutcome?;
    final listed = trashContents;
    if (outcome != null && listed is List<TrashItem>) {
      trashContents = [
        for (final item in listed)
          if (!outcome.doneIds.contains(item.id)) item,
      ];
    }
    return outcome;
  }

  Future<CleanupOutcome?> _answer(CleanupAction action, List<int> ids) async {
    actions.add(action);
    calls.add(ids);
    final answer = calls.length <= answers.length
        ? answers[calls.length - 1]
        : moved(ids);
    return _leaveTrash(answer);
  }
}
