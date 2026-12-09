import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../logic/ads_service.dart';
import '../logic/compress_run_view_model.dart';
import '../logic/scan_view_model.dart';
import '../logic/trash_view_model.dart';
import 'compress_run_screen.dart';
import 'home_screen.dart';
import 'scan_screen.dart';
import 'settings_screen.dart';
import 'trash_screen.dart';

/// The three top-level tabs (USER_FLOWS §1). Child screens are pushed on the
/// root Navigator, so they cover the navigation bar.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.screens = const [HomeScreen(), TrashScreen(), SettingsScreen()],
    this.initialTab = 0,
  });

  static const trashTab = 1;

  /// A fresh shell on [tab], for a screen above Home that leaves to another tab.
  static Route<void> page({required int tab}) =>
      MaterialPageRoute(builder: (_) => AppShell(initialTab: tab));

  /// Switches the shell [context] sits in to [tab], for a screen inside a tab.
  static void select(BuildContext context, int tab) =>
      context.findAncestorStateOfType<_AppShellState>()!._select(tab);

  /// One per tab. Replaced only by tests, which need content that scrolls.
  final List<Widget> screens;
  final int initialTab;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  late var _tab = widget.initialTab;
  // Keeps tab state when the window crosses the rail breakpoint.
  final _tabsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _openScanIfAsked();
      _openCompressIfAsked();
      // UMP only once S02 shows, never over S01 or the permission dialog (§7.1).
      unawaited(context.read<AdsService?>()?.start());
    });
    if (_tab == AppShell.trashTab) _readTrash();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _openScanIfAsked();
    _openCompressIfAsked();
    if (_tab == AppShell.trashTab) _readTrash();
  }

  /// The trash changes outside the app, so S10 reads it each time it shows.
  void _readTrash() => unawaited(context.read<TrashViewModel>().refresh());

  /// A tap on the scan notification (N01) opens S03, unless it is on top already.
  Future<void> _openScanIfAsked() async {
    if (!await context.read<ScanViewModel>().takeOpenRequest() || !mounted) {
      return;
    }
    final navigator = Navigator.of(context);
    var scanOnTop = false;
    // Reads the top route; returning true pops nothing.
    navigator.popUntil((route) {
      scanOnTop = ScanScreen.isPage(route);
      return true;
    });
    if (!scanOnTop) unawaited(navigator.push(ScanScreen.page()));
  }

  /// A tap on the compression notification (N04) opens S13, unless it is on top already.
  Future<void> _openCompressIfAsked() async {
    if (!await context.read<CompressRunViewModel>().takeOpenRequest() ||
        !mounted) {
      return;
    }
    final navigator = Navigator.of(context);
    var onTop = false;
    navigator.popUntil((route) {
      onTop = CompressRunScreen.isPage(route);
      return true;
    });
    if (!onTop) unawaited(navigator.push(CompressRunScreen.page()));
  }

  void _select(int tab) {
    setState(() => _tab = tab);
    if (tab == AppShell.trashTab) _readTrash();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    // Back goes to Home before it leaves the app (USER_FLOWS §5).
    canPop: _tab == 0,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _select(0);
    },
    child: _layout(context),
  );

  Widget _layout(BuildContext context) {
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
      children: widget.screens,
    );

    // DESIGN_SYSTEM §9.
    if (MediaQuery.sizeOf(context).width < 600) {
      // NavigationBar caps label scaling at 1.3 but keeps its 80dp height, which
      // cuts off a label that wraps; grow it with the text.
      final scaled = MediaQuery.textScalerOf(context)
          .clamp(maxScaleFactor: 1.3)
          .scale(16);
      return Scaffold(
        body: content,
        bottomNavigationBar: NavigationBar(
          height: scaled > 16 ? 80 + (scaled - 16) * 5 : 80,
          selectedIndex: _tab,
          onDestinationSelected: _select,
          destinations: [
            for (final (icon, label) in tabs)
              NavigationDestination(icon: Icon(icon), label: label),
          ],
        ),
      );
    }
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final theme = Theme.of(context);
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            scrollable: true,
            labelType: NavigationRailLabelType.all,
            // The M3 rail default is onSurface; the bar and mockup use onSurfaceVariant.
            unselectedLabelTextStyle: theme.textTheme.labelMedium!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            selectedIndex: _tab,
            onDestinationSelected: _select,
            destinations: [
              for (final (icon, label) in tabs)
                NavigationRailDestination(icon: Icon(icon), label: Text(label)),
            ],
          ),
          Expanded(
            // The rail already pads the start inset.
            child: MediaQuery.removePadding(
              context: context,
              removeLeft: !rtl,
              removeRight: rtl,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: content,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
