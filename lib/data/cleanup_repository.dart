import 'core_api.g.dart';

/// Moves media through the system confirmation dialog (SYSTEM_DESIGN §5.4).
class CleanupRepository {
  CleanupRepository(this._api);

  final CoreHostApi _api;

  /// One dialog for at most [CoreHostApi.trash]'s limit; null when dismissed.
  Future<CleanupOutcome?> trash(List<int> ids) => _api.trash(ids);

  /// As [trash], for [CoreHostApi.deletePermanently].
  Future<CleanupOutcome?> deletePermanently(List<int> ids) =>
      _api.deletePermanently(ids);

  /// As [trash], for [CoreHostApi.restore]: out of the trash again.
  Future<CleanupOutcome?> restore(List<int> ids) => _api.restore(ids);

  /// What the system trash holds, as far as this app can read it.
  Future<List<TrashItem>> trashItems() => _api.trashItems();
}
