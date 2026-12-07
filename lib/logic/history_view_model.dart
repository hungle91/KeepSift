import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/history_repository.dart';

enum HistoryStatus { loading, failed, empty, ready }

/// S11: read once when the screen opens and again on "Try again".
class HistoryViewModel extends ChangeNotifier {
  HistoryViewModel(this._repository);

  final HistoryRepository _repository;
  var _disposed = false;
  var status = HistoryStatus.loading;
  CleanupHistory? history;

  Future<void> load() async {
    status = HistoryStatus.loading;
    notifyListeners();
    try {
      final read = await _repository.cleanupHistory();
      history = read;
      status = read.entries.isEmpty ? HistoryStatus.empty : HistoryStatus.ready;
    } catch (_) {
      status = HistoryStatus.failed;
    }
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
