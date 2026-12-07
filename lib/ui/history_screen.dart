import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';

/// S11. Only its app bar until #55 fills it from `cleanup_log`.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'history'),
    builder: (_) => const HistoryScreen(),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(AppLocalizations.of(context).historyTitle)),
  );
}
