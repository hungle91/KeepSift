import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'ui/home_screen.dart';

void main() {
  runApp(const SpaceSenseApp());
}

class SpaceSenseApp extends StatelessWidget {
  const SpaceSenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      // Not AppLocalizations.localizationsDelegates: gen_l10n still lists the SDK's
      // Material delegates, which material_ui widgets cannot see.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: const HomeScreen(),
    );
  }
}
