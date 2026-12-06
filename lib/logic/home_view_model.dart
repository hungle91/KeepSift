import 'package:flutter/foundation.dart';

import '../data/core_api.g.dart';
import '../data/storage_repository.dart';

/// S02 storage figures. A failed read keeps the last figures, which stay in
/// memory only.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repository);

  final StorageRepository _repository;
  var _reading = false;
  var _disposed = false;

  StorageSummary? summary;
  var failed = false;

  /// Nothing to show yet and no failure to report.
  bool get loading => summary == null && !failed;

  Future<void> load() async {
    if (_reading) return;
    _reading = true;
    if (summary == null && failed) {
      failed = false;
      notifyListeners();
    }
    try {
      summary = await _repository.summary();
      failed = false;
    } catch (_) {
      failed = true;
    }
    _reading = false;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
