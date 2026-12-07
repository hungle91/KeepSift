import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/cleanup_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/results_view_model.dart';
import 'app_shell.dart';
import 'result_summary.dart';
import 'scan_screen.dart';
import 'theme.dart';

/// Moves the selection of S04 or S05 to the trash. S09 replaces the screens
/// above Home once the user agrees to the first dialog; a dismissed dialog
/// leaves the screen and the selection as they were (SCREENS S04).
Future<void> trashSelection(BuildContext context) async {
  final results = context.read<ResultsViewModel>();
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final failed = AppLocalizations.of(context).cleanupTrashFailed;
  final cleanup = CleanupViewModel(
    context.read<CleanupRepository>(),
    onRemoved: results.removeItems,
  );
  final start = await cleanup.start(results.selectedIds);
  if (start == CleanupStart.confirmed) {
    unawaited(
      navigator.pushAndRemoveUntil(
        CleanupScreen.page(cleanup),
        (route) => route.isFirst,
      ),
    );
    return;
  }
  cleanup.dispose();
  if (start == CleanupStart.failed) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}

/// S09 (SCREENS S09). Back and "Done" return to Home, never to the list the
/// items left.
class CleanupScreen extends StatelessWidget {
  const CleanupScreen({super.key});

  /// The screen owns [cleanup] from here on.
  static Route<void> page(CleanupViewModel cleanup) => MaterialPageRoute(
    settings: const RouteSettings(name: 'cleanup'),
    builder: (_) => ChangeNotifierProvider(
      create: (_) => cleanup,
      child: const CleanupScreen(),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<CleanupViewModel>();
    // Leaving mid-run would hide what the batches still to come end with.
    return PopScope(
      canPop: !model.running,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: model.running
                  ? Semantics(
                      liveRegion: true,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(Space.s16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 12,
                            children: [
                              SizedBox(
                                width: 200,
                                child: ScanBar(label: l10n.cleanupTrashing),
                              ),
                              Text(
                                l10n.cleanupTrashing,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : _Result(model),
            ),
          ),
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result(this.model);

  final CleanupViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final failed = model.failedIds.length;
    final partial = failed > 0;
    final idle = !model.busy;
    final undo = Text(l10n.cleanupUndoButton, textAlign: TextAlign.center);
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.s16,
              48,
              Space.s16,
              Space.s16,
            ),
            child: Column(
              spacing: Space.s16,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.s24),
                  child: Column(
                    spacing: 12,
                    children: [
                      Icon(
                        partial ? Icons.warning : Icons.check_circle,
                        size: 64,
                        color: partial
                            ? theme.colorScheme.error
                            : theme.colorScheme.primary,
                      ),
                      Semantics(
                        header: true,
                        liveRegion: true,
                        child: Text(
                          partial
                              ? l10n.cleanupPartialTitle(
                                  model.doneIds.length,
                                  failed,
                                )
                              : l10n.cleanupTrashedTitle(model.doneIds.length),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      Text(
                        partial
                            ? l10n.cleanupPartialBody(failed)
                            : l10n.cleanupTrashedBody,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                ResultSummary(freedBytes: 0, heldBytes: model.doneBytes),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Space.s16,
            Space.s8,
            Space.s16,
            Space.s16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Space.s8,
            children: [
              if (partial) ...[
                OutlinedButton(
                  onPressed: idle ? model.retry : null,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    l10n.cleanupRetryButton(failed),
                    textAlign: TextAlign.center,
                  ),
                ),
                // Undo waits for #51.
                TextButton(
                  onPressed: null,
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: undo,
                ),
              ] else ...[
                TextButton(
                  onPressed: idle
                      ? () => Navigator.of(context).pushAndRemoveUntil(
                          AppShell.page(tab: AppShell.trashTab),
                          (_) => false,
                        )
                      : null,
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    l10n.cleanupEmptyTrashButton,
                    textAlign: TextAlign.center,
                  ),
                ),
                // Undo waits for #51.
                OutlinedButton(
                  onPressed: null,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: undo,
                ),
              ],
              FilledButton(
                onPressed: idle
                    ? () =>
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst)
                    : null,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  textStyle: theme.textTheme.titleMedium,
                ),
                child: Text(l10n.cleanupDoneButton),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
