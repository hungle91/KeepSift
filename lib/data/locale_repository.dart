import 'core_api.g.dart';

/// The app language Android keeps (SYSTEM_DESIGN §16.2).
class LocaleRepository {
  LocaleRepository(this._api);

  final CoreHostApi _api;

  /// A BCP 47 tag, or null to follow the system.
  Future<String?> appLocale() => _api.appLocale();

  Future<void> setAppLocale(String? tag) => _api.setAppLocale(tag);
}
