import 'package:keepsift/data/core_api.g.dart';
import 'package:keepsift/data/storage_repository.dart';

StorageSummary sampleSummary({int? audio = 4200000000}) => StorageSummary(
  totalBytes: 128000000000,
  freeBytes: 9400000000,
  imageBytes: 42100000000,
  videoBytes: 38700000000,
  audioBytes: audio,
);

class FakeStorage implements StorageRepository {
  FakeStorage([StorageSummary? summary])
    : _results = [summary ?? sampleSummary()];

  /// Each call takes the next entry, the last one repeating. An [Exception]
  /// entry is thrown; a [Future] entry is awaited.
  FakeStorage.sequence(this._results);

  final List<Object> _results;
  var calls = 0;

  @override
  Future<StorageSummary> summary() async {
    final next =
        _results[calls < _results.length ? calls : _results.length - 1];
    calls++;
    if (next is Exception) throw next;
    if (next is Future<StorageSummary>) return next;
    return next as StorageSummary;
  }
}
