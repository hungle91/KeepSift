import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// How loud the one button of a [StateView] is.
enum StateAction {
  filled,

  /// For a screen whose state is not a failure.
  outlined,

  /// A link to another screen, not a way out of this state.
  text,
}

/// C08. At most one button.
class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
    this.action = StateAction.filled,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  final StateAction action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(icon, size: 48, color: muted),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            Text(
              body,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium!.copyWith(color: muted),
            ),
            if (actionLabel case final label?)
              switch (action) {
                StateAction.filled => FilledButton(
                  onPressed: onAction,
                  child: Text(label),
                ),
                StateAction.outlined => OutlinedButton(
                  onPressed: onAction,
                  child: Text(label),
                ),
                StateAction.text => TextButton(
                  onPressed: onAction,
                  child: Text(label),
                ),
              },
          ],
        ),
      ),
    );
  }
}
