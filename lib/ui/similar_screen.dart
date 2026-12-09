import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/format_size.dart';
import '../logic/results_view_model.dart';
import 'cleanup_screen.dart';
import 'compare_screen.dart';
import 'dup_group_card.dart';
import 'group_screen.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';
import 'what_if_bar.dart';

/// The similar photos the full-library scan found (SCREENS S04, F26). Nothing is selected at first.
class SimilarScreen extends StatelessWidget {
  const SimilarScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'similar'),
    builder: (_) => const SimilarScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<ResultsViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.similarTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: switch (model.similarStatus) {
            ResultsStatus.loading => const Skeleton([
              (64, 0.6),
              (200, 1),
              (200, 1),
            ]),
            ResultsStatus.failed => StateView(
              icon: Icons.warning,
              title: l10n.scanErrorTitle,
              body: l10n.resultsErrorBody,
              actionLabel: l10n.retryButton,
              onAction: model.retry,
            ),
            ResultsStatus.empty => StateView(
              icon: Icons.check_circle,
              title: l10n.similarEmptyTitle,
              body: l10n.resultsScanned(model.scannedCount),
              actionLabel: l10n.similarBackButton,
              action: StateAction.outlined,
              onAction: () => Navigator.of(context).pop(),
            ),
            ResultsStatus.ready => _Similar(model),
          },
        ),
      ),
    );
  }
}

class _Similar extends StatelessWidget {
  const _Similar(this.model);

  final ResultsViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final groups = model.similarGroups;
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.s16,
              Space.s8,
              Space.s16,
              Space.s16,
            ),
            itemCount: groups.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: Space.s16),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        formatSize(l10n, model.similarBytes),
                        style: theme.textTheme.displaySmall!.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    Text(
                      l10n.similarSummary(l10n.resultsGroups(groups.length)),
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                );
              }
              final group = groups[index - 1];
              return DupGroupCard(
                key: ValueKey(group.id),
                group: group,
                isSelected: model.isSelected,
                checked: model.groupChecked(group),
                onToggle: () => model.toggleGroup(group),
                onOpenGroup: () =>
                    Navigator.of(context).push(GroupScreen.page(group.id)),
                onOpenPhoto: (item) => Navigator.of(context).push(
                  CompareScreen.page(
                    group.items,
                    initial: group.items.indexOf(item),
                    group: group,
                  ),
                ),
              );
            },
          ),
        ),
        if (model.selectedCountIn(ResultsScope.similar) > 0)
          WhatIfBar(
            count: model.selectedCountIn(ResultsScope.similar),
            bytes: model.selectedBytesIn(ResultsScope.similar),
            onTrash: () => runCleanup(
              context,
              CleanupAction.trash,
              scope: ResultsScope.similar,
            ),
            onDelete: () => runCleanup(
              context,
              CleanupAction.deletePermanently,
              scope: ResultsScope.similar,
            ),
          ),
      ],
    );
  }
}
