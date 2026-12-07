import 'core_api.g.dart';

/// What `cleanup_log` holds, for S11 (SYSTEM_DESIGN §6).
class HistoryRepository {
  HistoryRepository(this._api);

  final CoreHostApi _api;

  Future<CleanupHistory> cleanupHistory() => _api.cleanupHistory();
}
