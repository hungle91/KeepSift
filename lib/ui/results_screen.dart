import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart' show ScanMode;
import '../l10n/app_localizations.dart';
import '../logic/analytics.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/entitlement_view_model.dart';
import '../logic/format_size.dart';
import '../logic/results_view_model.dart';
import '../logic/scan_view_model.dart';
import 'ad_slot.dart';
import 'cleanup_screen.dart';
import 'compare_screen.dart';
import 'dup_group_card.dart';
import 'group_screen.dart';
import 'limited_access_banner.dart';
import 'pro_screen.dart';
import 'scan_screen.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';
import 'what_if_bar.dart';

/// S04 (SCREENS S04). Opens on the scan result the app holds.
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'results'),
    builder: (_) => const ResultsScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<ResultsViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.resultsTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: switch (model.status) {
            ResultsStatus.loading => const Skeleton([
              (64, 0.6),
              (200, 1),
              (200, 1),
            ]),
            ResultsStatus.failed => StateView(
              icon: Icons.warning,
              title: l10n.scanErrorTitle,
              body: l10n.resultsErrorBody,
              actionLabel: l10n.resultsRescanButton,
              onAction: () {
                unawaited(context.read<ScanViewModel>().start());
                Navigator.of(context).pushReplacement(ScanScreen.page());
              },
            ),
            ResultsStatus.empty => StateView(
              icon: Icons.check_circle,
              title: l10n.resultsEmptyTitle,
              body: model.skippedCount > 0
                  ? l10n.resultsJoin(
                      l10n.resultsScanned(model.scannedCount),
                      l10n.resultsSkipped(model.skippedCount),
                    )
                  : l10n.resultsScanned(model.scannedCount),
              actionLabel: l10n.resultsHomeButton,
              action: StateAction.outlined,
              onAction: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
            ),
            ResultsStatus.ready => _Results(model),
          },
        ),
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const _Results(this.model);

  final ResultsViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final visible = model.visibleGroups;
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Space.s16,
                  Space.s8,
                  Space.s16,
                  0,
                ),
                sliver: SliverList.list(
                  children: [
                    const LimitedAccessBanner(),
                    if (visible.isNotEmpty) _Figures(model),
                    const _SimilarButton(),
                    _Filters(model),
                  ],
                ),
              ),
              if (visible.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: StateView(
                    icon: Icons.check_circle,
                    title: model.filter == ResultFilter.exact
                        ? l10n.resultsFilterEmptyExact
                        : l10n.resultsFilterEmptyBurst,
                    body: l10n.resultsFilterEmptyBody,
                    actionLabel: l10n.resultsShowAll,
                    action: StateAction.outlined,
                    onAction: () => model.setFilter(ResultFilter.all),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    Space.s16,
                    Space.s8,
                    Space.s16,
                    Space.s16,
                  ),
                  sliver: SliverList.separated(
                    itemCount: visible.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: Space.s16),
                    itemBuilder: (context, index) {
                      final group = visible[index];
                      final card = DupGroupCard(
                        key: ValueKey(group.id),
                        group: group,
                        isSelected: model.isSelected,
                        checked: model.groupChecked(group),
                        onToggle: () => model.toggleGroup(group),
                        onOpenGroup: () =>
                            Navigator.of(context)
                                .push(GroupScreen.page(group.id)),
                        onOpenPhoto: (item) => Navigator.of(context).push(
                          CompareScreen.page(
                            group.items,
                            initial: group.items.indexOf(item),
                            group: group,
                          ),
                        ),
                      );
                      // After the second group, so far from the two cleanup buttons.
                      return index == 1
                          ? Column(children: [card, const AdSlot()])
                          : card;
                    },
                  ),
                ),
            ],
          ),
        ),
        if (model.selectedCount > 0)
          WhatIfBar(
            count: model.selectedCount,
            bytes: model.selectedBytes,
            onTrash: () => runCleanup(context, CleanupAction.trash),
            onDelete: () =>
                runCleanup(context, CleanupAction.deletePermanently),
          ),
      ],
    );
  }
}

/// F26: the full-library scan, for Pro; Free sees "Pro" and gets S16.
class _SimilarButton extends StatelessWidget {
  const _SimilarButton();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pro = context.watch<EntitlementViewModel?>()?.isPro ?? false;
    final scanning = context.select<ScanViewModel, bool>((m) => m.running);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s8),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton(
          onPressed: scanning
              ? null
              : () {
                  final navigator = Navigator.of(context);
                  if (pro) {
                    unawaited(
                      context.read<ScanViewModel>().start(ScanMode.fullLibrary),
                    );
                    navigator.push(ScanScreen.page());
                  } else {
                    context.read<Analytics?>()?.paywallView('similar');
                    navigator.push(ProScreen.page());
                  }
                },
          child: Text(
            pro ? l10n.resultsSimilarButton : l10n.resultsSimilarButtonPro,
          ),
        ),
      ),
    );
  }
}

class _Figures extends StatelessWidget {
  const _Figures(this.model);

  final ResultsViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final groups = l10n.resultsGroups(model.groups.length);
    final skipped = model.skippedCount;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              formatSize(l10n, model.bytesReclaimable),
              style: theme.textTheme.displaySmall!.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          Text(
            skipped > 0
                ? l10n.resultsJoin(groups, l10n.resultsSkipped(skipped))
                : groups,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters(this.model);

  final ResultsViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labels = {
      ResultFilter.all: l10n.filterAll,
      ResultFilter.exact: l10n.filterExact,
      ResultFilter.burst: l10n.filterBurst,
    };
    return Semantics(
      container: true,
      label: l10n.filterLabel,
      child: Wrap(
        spacing: Space.s8,
        children: [
          for (final filter in ResultFilter.values)
            FilterChip(
              label: Text(labels[filter]!),
              selected: model.filter == filter,
              showCheckmark: false,
              onSelected: (_) => model.setFilter(filter),
            ),
        ],
      ),
    );
  }
}
