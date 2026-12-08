import 'dart:async';

import 'package:keepsift/data/locale_repository.dart';

class FakeLocaleRepository implements LocaleRepository {
  FakeLocaleRepository([this.stored]);

  /// What Android keeps; null follows the system.
  String? stored;

  /// While set, reads wait for it.
  Completer<String?>? slowRead;

  /// Thrown by the next writes while set.
  Exception? writeError;
  final writes = <String?>[];

  @override
  Future<String?> appLocale() async => slowRead?.future ?? stored;

  @override
  Future<void> setAppLocale(String? tag) async {
    writes.add(tag);
    if (writeError != null) throw writeError!;
    stored = tag;
  }
}
