import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../logic/app_languages.dart';
import '../logic/locale_view_model.dart';

/// S18 (SCREENS S18): a pick applies at once and the screen stays.
class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'language'),
    builder: (_) => const LanguageScreen(),
  );

  static const _system = -1;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<LocaleViewModel>();
    final picked = model.language;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.languageTitle)),
      body: RadioGroup<int>(
        groupValue: picked == null ? _system : appLanguages.indexOf(picked),
        onChanged: (index) => model.select(
          index == null || index == _system ? null : appLanguages[index],
        ),
        child: ListView(
          children: [
            _Row(value: _system, child: Text(l10n.languageSystem)),
            for (final (i, language) in appLanguages.indexed)
              _Row(value: i, child: LanguageName(language)),
          ],
        ),
      ),
    );
  }
}

/// [language]'s own name, in its glyphs, read out by screen readers in its voice.
class LanguageName extends StatelessWidget {
  const LanguageName(this.language, {super.key});

  final AppLanguage language;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(text: language.name, locale: language.locale),
    locale: language.locale,
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.value, required this.child});

  final int value;
  final Widget child;

  @override
  Widget build(BuildContext context) => RadioListTile<int>(
    value: value,
    title: child,
    minTileHeight: 56,
    controlAffinity: ListTileControlAffinity.leading,
  );
}
