import 'package:material_ui/material_ui.dart';

/// C07. The sentence comes from the reason code through ARB (SYSTEM_DESIGN §5.3).
class ReasonLine extends StatelessWidget {
  const ReasonLine(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
