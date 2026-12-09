import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/format_size.dart';
import '../logic/reason_text.dart';
import '../logic/results_view_model.dart';
import 'cleanup_screen.dart';
import 'compare_screen.dart';
import 'media_thumb.dart';
import 'reason_line.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';
import 'what_if_bar.dart';

/// S05 (SCREENS S05). Shares the selection with S04 through [ResultsViewModel].
class GroupScreen extends StatelessWidget {
  const GroupScreen({super.key, required this.groupId});

  final int groupId;

  static Route<void> page(int groupId) => MaterialPageRoute(
    settings: const RouteSettings(name: 'group'),
    builder: (_) => GroupScreen(groupId: groupId),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<ResultsViewModel>();
    final group = model.groupsStatus == ResultsStatus.ready
        ? model.groupById(groupId)
        : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          group == null
              ? l10n.groupFallbackTitle
              : l10n.resultsJoin(switch (group.type) {
                  GroupType.exact => l10n.filterExact,
                  GroupType.burst => l10n.filterBurst,
                  GroupType.similar => l10n.filterSimilar,
                }, l10n.groupScreenPhotos(group.items.length)),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: switch (model.groupsStatus) {
            ResultsStatus.loading => const Skeleton([
              (20, 1),
              (220, 1),
              (220, 1),
            ]),
            ResultsStatus.failed => StateView(
              icon: Icons.warning,
              title: l10n.groupErrorTitle,
              body: l10n.groupErrorBody,
              actionLabel: l10n.retryButton,
              onAction: model.retry,
            ),
            _ when group == null => StateView(
              icon: Icons.info_outline,
              title: l10n.groupEmptyTitle,
              body: l10n.groupEmptyBody,
              actionLabel: l10n.groupEmptyButton,
              action: StateAction.outlined,
              onAction: () => Navigator.of(context).pop(),
            ),
            _ => _Group(model, group),
          },
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group(this.model, this.group);

  final ResultsViewModel model;
  final ResultGroup group;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final reason = reasonText(
      l10n,
      ReasonGroup.of(group.type),
      group.reasonCode,
      group.reasonParams,
      withKeeper: !group.keeperChanged,
    );
    final scope = group.type == GroupType.similar
        ? ResultsScope.similar
        : ResultsScope.listed;
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: group.items.length + 1,
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.s16,
              Space.s8,
              Space.s16,
              Space.s16,
            ),
            itemBuilder: (context, index) {
              if (index == 0) {
                return reason == null
                    ? const SizedBox()
                    : Padding(
                        padding: const EdgeInsets.only(bottom: Space.s16),
                        child: ReasonLine(reason),
                      );
              }
              final i = index - 1;
              final item = group.items[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: Space.s16),
                child: _PhotoCard(
                  key: ValueKey(item.id),
                  item: item,
                  position: i + 1,
                  keep: i == 0,
                  selected: model.isSelected(item.id),
                  onOpen: () => Navigator.of(context).push(
                    CompareScreen.page(group.items, initial: i, group: group),
                  ),
                  onToggle: () => model.toggle(item.id),
                  onKeep: () => model.setKeeper(group, item.id),
                ),
              );
            },
          ),
        ),
        if (model.selectedCountIn(scope) > 0)
          WhatIfBar(
            count: model.selectedCountIn(scope),
            bytes: model.selectedBytesIn(scope),
            onTrash: () =>
                runCleanup(context, CleanupAction.trash, scope: scope),
            onDelete: () => runCleanup(
              context,
              CleanupAction.deletePermanently,
              scope: scope,
            ),
          ),
      ],
    );
  }
}

class _PhotoCard extends StatelessWidget {
  const _PhotoCard({
    super.key,
    required this.item,
    required this.position,
    required this.keep,
    required this.selected,
    required this.onOpen,
    required this.onToggle,
    required this.onKeep,
  });

  static const _photoHeight = 280.0;

  final MediaItem item;
  final int position;
  final bool keep;
  final bool selected;
  final VoidCallback onOpen;
  final VoidCallback onToggle;
  final VoidCallback onKeep;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final when = DateTime.fromMillisecondsSinceEpoch(item.dateMillis);
    final size = formatSize(l10n, item.sizeBytes);
    final folder = item.folder;
    final info = folder == null
        ? l10n.groupPhotoInfo(when, when, size)
        : l10n.groupPhotoInfoFolder(when, when, size, folder);
    return Material(
      color: scheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(Radii.md),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            excludeSemantics: true,
            label: l10n.groupPhotoLabel(position, keep ? 'kept' : 'none'),
            onTap: onOpen,
            child: InkWell(
              onTap: onOpen,
              child: SizedBox(
                height: _photoHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(color: scheme.surfaceContainerHigh),
                    MediaImage(
                      item.id,
                      iconOnError: true,
                      size: 768,
                      fit: BoxFit.contain,
                    ),
                    if (keep)
                      PositionedDirectional(
                        start: Space.s4,
                        bottom: Space.s4,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: scheme.tertiaryContainer,
                            borderRadius: BorderRadius.circular(Radii.sm),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Space.s8,
                              vertical: 2,
                            ),
                            child: Text(
                              l10n.thumbKeep,
                              style: theme.textTheme.labelMedium!.copyWith(
                                color: scheme.onTertiaryContainer,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: Space.s16,
              end: Space.s8,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Space.s8),
                    child: Text(info, style: theme.textTheme.bodyMedium),
                  ),
                ),
                if (!keep)
                  SizedBox.square(
                    dimension: 48,
                    child: Checkbox(
                      value: selected,
                      onChanged: (_) => onToggle(),
                      semanticLabel: l10n.groupSelectPhoto(position),
                    ),
                  ),
              ],
            ),
          ),
          if (!keep)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: onKeep,
                child: Text(l10n.groupKeepThis),
              ),
            ),
        ],
      ),
    );
  }
}
