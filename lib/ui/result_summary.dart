import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import 'theme.dart';

/// C10. Freed now and held in the trash, side by side and never added up.
class ResultSummary extends StatelessWidget {
  const ResultSummary({
    super.key,
    required this.freedBytes,
    required this.heldBytes,
  });

  final int freedBytes;
  final int heldBytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cards = [
      _Figure(formatSize(l10n, freedBytes), l10n.cleanupFreedNow),
      _Figure(formatSize(l10n, heldBytes), l10n.cleanupHeldInTrash),
    ];
    // Very large text leaves a size no room beside the other one.
    if (MediaQuery.textScalerOf(context).scale(1) > 1.5) {
      return Column(spacing: Space.s8, children: cards);
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Space.s8,
        children: [for (final card in cards) Expanded(child: card)],
      ),
    );
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.size, this.label);

  final String size;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      container: true,
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(Radii.md),
        child: Padding(
          padding: const EdgeInsets.all(Space.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Space.s8,
            children: [
              Text(
                size,
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(label, style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}
