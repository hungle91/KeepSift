import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(
        // Disabled until the native scan is implemented.
        child: FilledButton(onPressed: null, child: Text(l10n.scanButton)),
      ),
    );
  }
}
