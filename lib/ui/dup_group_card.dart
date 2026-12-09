import 'package:material_ui/material_ui.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/reason_text.dart';
import '../logic/results_view_model.dart';
import 'media_thumb.dart';
import 'reason_line.dart';
import 'theme.dart';

/// C05. A group shows at most three tiles; past three, the third is "+N" and opens the group.
class DupGroupCard extends StatelessWidget {
  const DupGroupCard({
    super.key,
    required this.group,
    required this.isSelected,
    required this.checked,
    required this.onToggle,
    required this.onOpenGroup,
    required this.onOpenPhoto,
  });

  static const _tiles = 3;

  final ResultGroup group;
  final bool Function(int mediaId) isSelected;
  final bool checked;
  final VoidCallback onToggle;
  final VoidCallback onOpenGroup;
  final ValueChanged<MediaItem> onOpenPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final size = formatSize(l10n, group.bytesReclaimable);
    final reason = reasonText(
      l10n,
      ReasonGroup.of(group.type),
      group.reasonCode,
      group.reasonParams,
      withKeeper: !group.keeperChanged,
    );
    final items = group.items;
    final overflow = items.length > _tiles;
    final shown = overflow ? items.take(_tiles - 1).toList() : items;
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(Radii.md),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpenGroup,
        child: Padding(
          padding: const EdgeInsets.all(Space.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Space.s8,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Space.s8,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(switch (group.type) {
                          GroupType.exact => l10n.groupTitleExact(size),
                          GroupType.burst => l10n.groupTitleBurst(size),
                          GroupType.similar => l10n.groupTitleSimilar(size),
                        }, style: theme.textTheme.titleMedium),
                        if (reason != null) ReasonLine(reason),
                      ],
                    ),
                  ),
                  // Keeps the 48dp target inside the card padding.
                  Transform.translate(
                    offset: Offset(
                      Directionality.of(context) == TextDirection.rtl
                          ? -Space.s8
                          : Space.s8,
                      -Space.s8,
                    ),
                    child: SizedBox.square(
                      dimension: 48,
                      child: Checkbox(
                        value: checked,
                        onChanged: (_) => onToggle(),
                        semanticLabel: l10n.groupSelectLabel,
                      ),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: Space.s8,
                runSpacing: Space.s8,
                children: [
                  for (final (i, item) in shown.indexed)
                    MediaThumb(
                      mediaId: item.id,
                      keep: item.id == group.keeper.id,
                      selected: isSelected(item.id),
                      label: l10n.thumbLabel(
                        i + 1,
                        item.id == group.keeper.id
                            ? 'kept'
                            : isSelected(item.id)
                            ? 'selected'
                            : 'none',
                      ),
                      onTap: () => onOpenPhoto(item),
                    ),
                  if (overflow)
                    MoreThumb(
                      count: items.length - shown.length,
                      label: l10n.thumbMoreLabel(items.length - shown.length),
                      onTap: onOpenGroup,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
