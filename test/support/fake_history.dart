import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/history_repository.dart';

class FakeHistoryRepository implements HistoryRepository {
  /// One per call, in order: a [CleanupHistory], an [Exception] to throw, or a
  /// [Future]. The last answer repeats.
  final answers = <Object>[];
  var reads = 0;

  @override
  Future<CleanupHistory> cleanupHistory() async {
    final answer = answers[reads < answers.length ? reads : answers.length - 1];
    reads++;
    if (answer is Exception) throw answer;
    if (answer is Future<CleanupHistory>) return answer;
    return answer as CleanupHistory;
  }
}
