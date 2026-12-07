import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// Grey blocks laid out like the content, as (height, width fraction). Appears only
/// after a second, so a quick read never flashes it.
class Skeleton extends StatelessWidget {
  const Skeleton(this.blocks, {super.key});

  final List<(double, double)> blocks;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHigh;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(seconds: 1),
      builder: (context, t, child) => t < 1 ? const SizedBox() : child!,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          Space.s16,
          Space.s8,
          Space.s16,
          Space.s16,
        ),
        child: Semantics(
          label: AppLocalizations.of(context).loadingLabel,
          container: true,
          child: ExcludeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Space.s16,
              children: [
                for (final (height, fraction) in blocks)
                  FractionallySizedBox(
                    widthFactor: fraction,
                    alignment: AlignmentDirectional.centerStart,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(Radii.md),
                      ),
                      child: SizedBox(height: height),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
