import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// A notice above the content with one action under the text.
class StatusBanner extends StatelessWidget {
  const StatusBanner({
    super.key,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.md),
        child: MaterialBanner(
          backgroundColor: scheme.surfaceContainer,
          dividerColor: Colors.transparent,
          forceActionsBelow: true,
          content: Text(message),
          actions: [TextButton(onPressed: onAction, child: Text(actionLabel))],
        ),
      ),
    );
  }
}
