import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/history_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/history_view_model.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';

/// S11 (SCREENS S11): what `cleanup_log` holds, read only.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'history'),
    builder: (_) => const HistoryScreen(),
  );

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) =>
          HistoryViewModel(context.read<HistoryRepository>())..load(),
      child: Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context).historyTitle)),
        body: const _Body(),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<HistoryViewModel>();
    return switch (model.status) {
      HistoryStatus.loading => const Skeleton([
        (64, 1),
        (56, 1),
        (56, 1),
        (56, 1),
      ]),
      HistoryStatus.failed => StateView(
        icon: Icons.warning,
        title: l10n.historyErrorTitle,
        body: l10n.historyErrorBody,
        actionLabel: l10n.retryButton,
        onAction: model.load,
      ),
      HistoryStatus.empty => StateView(
        icon: Icons.info,
        title: l10n.historyEmptyTitle,
        body: l10n.historyEmptyBody,
      ),
      HistoryStatus.ready => _List(model.history!),
    };
  }
}

class _List extends StatelessWidget {
  const _List(this.history);

  final CleanupHistory history;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final date = DateFormat.yMd(l10n.localeName);
    return ListView.builder(
      padding: const EdgeInsetsDirectional.fromSTEB(
        Space.s16,
        Space.s8,
        Space.s16,
        Space.s16,
      ),
      itemCount: history.entries.length + 1,
      itemBuilder: (context, i) {
        if (i == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: Space.s8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    formatSize(l10n, history.freedBytes),
                    style: theme.textTheme.displaySmall!.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Text(
                  l10n.historyFreedNote,
                  style: theme.textTheme.bodyMedium!.copyWith(color: muted),
                ),
              ],
            ),
          );
        }
        final entry = history.entries[i - 1];
        final when = date.format(
          DateTime.fromMillisecondsSinceEpoch(entry.tsMillis),
        );
        final size = formatSize(l10n, entry.bytes);
        final (title, detail) = switch (entry.kind) {
          CleanupKind.trash => (
            l10n.cleanupTrashedTitle(entry.count),
            l10n.historyDetails(when, size),
          ),
          CleanupKind.deletePermanently => (
            l10n.cleanupDeletedTitle(entry.count),
            l10n.historyDetailsFreed(when, size),
          ),
          CleanupKind.restore => (
            l10n.cleanupRestored(entry.count),
            l10n.historyDetails(when, size),
          ),
        };
        return MergeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.s8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.bodyLarge),
                  Text(
                    detail,
                    style: theme.textTheme.bodyMedium!.copyWith(color: muted),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
