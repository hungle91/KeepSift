import 'package:flutter/widgets.dart';

import '../data/locale_repository.dart';
import 'app_languages.dart';

/// The app language for `MaterialApp` and S17, S18 (SYSTEM_DESIGN §16.2).
/// Android keeps it; this mirrors it, reading again when the locales change or
/// the app comes back, since the system Settings can change it too.
class LocaleViewModel extends ChangeNotifier with WidgetsBindingObserver {
  LocaleViewModel(this._repository, [this._tag]) {
    WidgetsBinding.instance.addObserver(this);
  }

  final LocaleRepository _repository;
  String? _tag;
  var _disposed = false;
  // Bumped by each pick, so an older read or a failed write never undoes a newer pick.
  var _picks = 0;

  /// Null follows the system.
  Locale? get locale => _tag == null ? null : localeFromTag(_tag!);

  /// The S18 row that shows as picked; null for "System default".
  AppLanguage? get language => _tag == null ? null : languageOf(_tag!);

  /// Applies at once; a failed write puts the last pick back.
  Future<void> select(AppLanguage? language) async {
    final saved = _tag;
    final pick = ++_picks;
    _set(language?.tag);
    try {
      await _repository.setAppLocale(language?.tag);
    } catch (_) {
      if (pick == _picks) _set(saved);
    }
  }

  Future<void> reload() async {
    final picks = _picks;
    try {
      final tag = await _repository.appLocale();
      if (picks == _picks) _set(tag);
    } catch (_) {
      // Keeps the last language read.
    }
  }

  void _set(String? tag) {
    if (_disposed || tag == _tag) return;
    _tag = tag;
    notifyListeners();
  }

  @override
  void didChangeLocales(List<Locale>? locales) => reload();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) reload();
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
