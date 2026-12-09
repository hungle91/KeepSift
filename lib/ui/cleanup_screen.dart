import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/cleanup_repository.dart';
import '../data/core_api.g.dart' show CategoryKind;
import '../data/storage_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/ads_service.dart';
import '../logic/analytics.dart';
import '../logic/category_view_model.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/format_size.dart';
import '../logic/results_view_model.dart';
import 'app_shell.dart';
import 'category_screen.dart';
import 'compress_screen.dart';
import 'result_summary.dart';
import 'results_screen.dart';
import 'scan_screen.dart';
import 'similar_screen.dart';
import 'theme.dart';

/// Moves the selection of S04 or S05 to the trash, or deletes it. S09 replaces
/// the screens above Home once the user agrees to the first dialog; a dismissed
/// dialog leaves the screen and the selection as they were (SCREENS S04).
///
/// A cleanup acts on the selection of one [scope] only, and "Undo" returns to
/// that list: S04, or the similar photos list.
Future<void> runCleanup(
  BuildContext context,
  CleanupAction action, {
  ResultsScope scope = ResultsScope.listed,
}) {
  final results = context.read<ResultsViewModel>();
  final before = results.snapshot();
  return _runCleanup(
    context,
    action,
    ids: results.selectedIdsIn(scope),
    bytes: results.selectedBytesIn(scope),
    onRemoved: results.removeItems,
    onRestored: (gone) => results.restore(before, gone: gone),
    undone: scope == ResultsScope.similar
        ? SimilarScreen.page
        : ResultsScreen.page,
  );
}

/// As [runCleanup], for the selection of S07. S04 may hold the same photos in
/// a group, so it drops them too; after an undo it reads the stored result
/// again, as after a restore on S10. Audio is in no group, so S04 keeps its
/// state then. Undo returns to S07, not S04.
Future<void> runCategoryCleanup(
  BuildContext context,
  CleanupAction action,
  CategoryViewModel category,
) {
  final results = context.read<ResultsViewModel>();
  return _runCleanup(
    context,
    action,
    ids: category.selectedIds,
    bytes: category.selectedBytes,
    onRemoved: (ids) {
      category.removeItems(ids);
      results.removeItems(ids);
    },
    onRestored: (_) {
      // S07 reads the list again when Undo reopens it.
      if (category.kind != CategoryKind.audio) unawaited(results.reload());
    },
    undone: () => CategoryScreen.page(category.kind),
  );
}

/// Moves the originals of S13 whose copies native found intact to the trash
/// (SCREENS S13). They may sit in a group of S04 or in the photos of S07, so
/// both drop them. Undo returns to S12. True once the first dialog is agreed.
Future<bool> runCompressCleanup(
  BuildContext context, {
  required List<int> ids,
  required int bytes,
}) {
  final results = context.read<ResultsViewModel>();
  final photos = context.read<CategoryViewModels?>()?.image;
  return _runCleanup(
    context,
    CleanupAction.trash,
    ids: ids,
    bytes: bytes,
    onRemoved: (ids) {
      results.removeItems(ids);
      photos?.removeItems(ids);
    },
    onRestored: (_) => unawaited(results.reload()),
    undone: CompressScreen.page,
  );
}

Future<bool> _runCleanup(
  BuildContext context,
  CleanupAction action, {
  required List<int> ids,
  required int bytes,
  required void Function(List<int> ids) onRemoved,
  required void Function(List<int> gone) onRestored,
  required Route<void> Function() undone,
}) async {
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final failed = switch (action) {
    CleanupAction.trash => l10n.cleanupTrashFailed,
    CleanupAction.deletePermanently => l10n.cleanupDeleteFailed,
  };
  final cleanup = CleanupViewModel(
    context.read<CleanupRepository>(),
    context.read<StorageRepository>(),
    action: action,
    onRemoved: onRemoved,
    onRestored: onRestored,
  );
  final ads = context.read<AdsService?>();
  final results = context.read<ResultsViewModel>();
  final analytics = context.read<Analytics?>();
  analytics?.selectionWhatIf(bytes);
  results.cleaning = true;
  final CleanupStart start;
  try {
    start = await cleanup.start(ids);
  } finally {
    results.cleaning = false;
  }
  if (start == CleanupStart.confirmed) {
    analytics?.deleteConfirmed(
      action == CleanupAction.trash ? 'trash' : 'delete',
      ids.length,
    );
    unawaited(ads?.preloadInterstitial());
    unawaited(
      navigator.pushAndRemoveUntil(
        CleanupScreen.page(cleanup, undone: undone),
        (route) => route.isFirst,
      ),
    );
    return true;
  }
  cleanup.dispose();
  if (start == CleanupStart.failed) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
  return false;
}

/// S09 (SCREENS S09). Back and "Done" return to Home, never to the list the
/// items left.
class CleanupScreen extends StatelessWidget {
  const CleanupScreen({super.key, required this.undone});

  /// The list the cleanup started from, which "Undo" returns to.
  final Route<void> Function() undone;

  /// The screen owns [cleanup] from here on.
  static Route<void> page(
    CleanupViewModel cleanup, {
    required Route<void> Function() undone,
  }) => MaterialPageRoute(
    settings: const RouteSettings(name: 'cleanup'),
    builder: (_) => ChangeNotifierProvider(
      create: (_) => cleanup,
      child: CleanupScreen(undone: undone),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<CleanupViewModel>();
    final loading = model.restoring
        ? l10n.cleanupRestoring
        : switch (model.action) {
            CleanupAction.trash => l10n.cleanupTrashing,
            CleanupAction.deletePermanently => l10n.cleanupDeleting,
          };
    final waiting = model.running || model.restoring;
    // Leaving mid-run would hide what the batches still to come end with.
    return PopScope(
      canPop: !waiting,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: waiting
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
                                child: ScanBar(label: loading),
                              ),
                              Text(
                                loading,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : _Result(model, undone: undone),
            ),
          ),
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result(this.model, {required this.undone});

  final CleanupViewModel model;
  final Route<void> Function() undone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final failed = model.failedIds.length;
    final done = model.doneIds.length;
    final partial = failed > 0;
    final idle = !model.busy;
    final delete = model.action == CleanupAction.deletePermanently;
    final storage = model.storageAfter;
    final title = switch ((delete, partial)) {
      (false, false) => l10n.cleanupTrashedTitle(done),
      (false, true) => l10n.cleanupPartialTitle(done, failed),
      (true, false) => l10n.cleanupDeletedTitle(done),
      (true, true) => l10n.cleanupDeletePartialTitle(done, failed),
    };
    final body = switch ((delete, partial)) {
      (false, false) => l10n.cleanupTrashedBody,
      (false, true) => l10n.cleanupPartialBody(failed),
      (true, false) =>
        storage == null
            ? null
            : l10n.cleanupDeletedFree(
                formatSize(l10n, storage.freeBytes),
                formatSize(l10n, storage.totalBytes),
              ),
      (true, true) => l10n.cleanupDeletePartialBody(failed),
    };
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
                          title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      if (body != null)
                        Text(
                          body,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                ResultSummary(
                  figures: [
                    (
                      bytes: delete ? model.doneBytes : 0,
                      label: l10n.cleanupFreedNow,
                    ),
                    (
                      bytes: delete ? 0 : model.doneBytes,
                      label: l10n.cleanupHeldInTrash,
                    ),
                  ],
                ),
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
                if (!delete)
                  TextButton(
                    onPressed: idle
                        ? () => _undo(context, model, undone)
                        : null,
                    style: TextButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: undo,
                  ),
              ] else if (!delete) ...[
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
                OutlinedButton(
                  onPressed: idle ? () => _undo(context, model, undone) : null,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: undo,
                ),
              ],
              FilledButton(
                onPressed: idle ? () => _done(context) : null,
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

Future<void> _done(BuildContext context) async {
  final navigator = Navigator.of(context);
  await context.read<AdsService?>()?.showInterstitial();
  navigator.popUntil((route) => route.isFirst);
}

/// "Undo" on S09: back to the list the cleanup started from (S04, or S07)
/// once the first dialog is agreed to; a dismissed or failed one stays here
/// (SCREENS S09).
Future<void> _undo(
  BuildContext context,
  CleanupViewModel model,
  Route<void> Function() back,
) async {
  final navigator = Navigator.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final analytics = context.read<Analytics?>();
  final undone = await model.undo();
  switch (undone.end) {
    case UndoEnd.cancelled:
      return;
    case UndoEnd.failed:
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.cleanupRestoreFailed)),
      );
      return;
    case UndoEnd.restored:
      if (undone.restored > 0) analytics?.trashRestore();
      unawaited(navigator.pushAndRemoveUntil(back(), (route) => route.isFirst));
  }
  final message = undone.left > 0
      ? l10n.cleanupRestorePartial(undone.restored, undone.left)
      : undone.restored > 0
      ? l10n.cleanupRestored(undone.restored)
      : null;
  if (message != null) messenger.showSnackBar(SnackBar(content: Text(message)));
}
