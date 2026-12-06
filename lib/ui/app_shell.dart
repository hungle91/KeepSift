import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'home_screen.dart';
import 'settings_screen.dart';
import 'trash_screen.dart';

/// The three top-level tabs (USER_FLOWS §1). Child screens are pushed on the
/// root Navigator, so they cover the navigation bar.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  var _tab = 0;
  // Keeps tab state when the window crosses the rail breakpoint.
  final _tabsKey = GlobalKey();

  void _select(int tab) => setState(() => _tab = tab);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tabs = [
      (Icons.home, l10n.navHome),
      (Icons.delete, l10n.navTrash),
      (Icons.tune, l10n.navSettings),
    ];
    // IndexedStack keeps each tab's scroll position and state.
    final content = IndexedStack(
      key: _tabsKey,
      index: _tab,
      children: const [HomeScreen(), TrashScreen(), SettingsScreen()],
    );

    // DESIGN_SYSTEM §9.
    if (MediaQuery.sizeOf(context).width < 600) {
      return Scaffold(
        body: content,
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: _select,
          destinations: [
            for (final (icon, label) in tabs)
              NavigationDestination(icon: Icon(icon), label: label),
          ],
        ),
      );
    }
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            scrollable: true,
            labelType: NavigationRailLabelType.all,
            selectedIndex: _tab,
            onDestinationSelected: _select,
            destinations: [
              for (final (icon, label) in tabs)
                NavigationRailDestination(icon: Icon(icon), label: Text(label)),
            ],
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: content,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
