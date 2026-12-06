import 'core_api.g.dart';

class StorageRepository {
  StorageRepository(this._api);

  final CoreHostApi _api;

  Future<StorageSummary> summary() => _api.getStorageSummary();
}
