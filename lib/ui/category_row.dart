import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// C02. Tappable only when [onTap] is set (its target screen exists).
class CategoryRow extends StatelessWidget {
  const CategoryRow({
    super.key,
    required this.color,
    required this.label,
    required this.value,
    this.info = false,
    this.onTap,
  });

  final Color color;
  final String label;
  final String value;

  /// The "Other" row: an info icon instead of the arrow.
  final bool info;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: Space.s16,
            vertical: Space.s4,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) => Row(
              spacing: 12,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(Radii.xs),
                  ),
                  child: const SizedBox.square(dimension: 12),
                ),
                Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
                // The value keeps its own width, up to half the row, so a
                // size never breaks between number and unit.
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth / 2,
                  ),
                  child: Text(
                    value,
                    textAlign: TextAlign.end,
                    style: theme.textTheme.bodyLarge!.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Icon(info ? Icons.info_outlined : Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
