import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import 'theme.dart';

/// C04. Fixed at the bottom while something is selected. A bar taller than half the
/// screen shrinks to the total and one button that opens the same content in a sheet.
/// Both actions are off while either runs.
class WhatIfBar extends StatefulWidget {
  const WhatIfBar({
    super.key,
    required this.count,
    required this.bytes,
    this.onTrash,
    this.onDelete,
  });

  final int count;
  final int bytes;

  /// Each runs until the system dialog is answered.
  final Future<void> Function()? onTrash;
  final Future<void> Function()? onDelete;

  @override
  State<WhatIfBar> createState() => _WhatIfBarState();
}

class _WhatIfBarState extends State<WhatIfBar> {
  final _fullKey = GlobalKey();
  var _compact = false;
  final _busy = ValueNotifier(false);

  @override
  void dispose() {
    _busy.dispose();
    super.dispose();
  }

  VoidCallback? _guard(bool busy, Future<void> Function()? action) =>
      busy || action == null
      ? null
      : () async {
          _busy.value = true;
          try {
            await action();
          } finally {
            // Gone once S09 has replaced the screen.
            if (mounted) _busy.value = false;
          }
        };

  Widget _actions({Key? key, String? closeLabel, VoidCallback? onClose}) =>
      ValueListenableBuilder(
        key: key,
        valueListenable: _busy,
        builder: (_, busy, _) => _Actions(
          count: widget.count,
          bytes: widget.bytes,
          onTrash: _guard(busy, widget.onTrash),
          onDelete: _guard(busy, widget.onDelete),
          closeLabel: closeLabel,
          onClose: onClose,
        ),
      );

  // Measures the full bar after layout; it stays laid out, off screen, while the
  // compact one shows, so the bar comes back when the text shrinks.
  void _measure(double screenHeight) {
    final box = _fullKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize || !mounted) return;
    final compact = box.size.height > screenHeight / 2;
    if (compact != _compact) setState(() => _compact = compact);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final height = MediaQuery.sizeOf(context).height;
    SchedulerBinding.instance.addPostFrameCallback((_) => _measure(height));
    final full = _actions(key: _fullKey);
    return Semantics(
      container: true,
      liveRegion: true,
      label: l10n.whatIfBarLabel,
      child: Material(
        color: Theme.of(context).colorScheme.surfaceContainer,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              Space.s16,
              12,
              Space.s16,
              Space.s16,
            ),
            // Scrolls for the one frame before the measure turns it compact.
            child: _compact
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Space.s8,
                    children: [
                      Offstage(child: full),
                      _Total(widget.count, widget.bytes),
                      FilledButton(
                        onPressed: _openSheet,
                        child: Text(l10n.whatIfCleanButton(widget.count)),
                      ),
                    ],
                  )
                : ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: height / 2),
                    child: SingleChildScrollView(child: full),
                  ),
          ),
        ),
      ),
    );
  }

  void _openSheet() {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          Space.s16,
          Space.s24,
          Space.s16,
          Space.s16,
        ),
        child: _actions(
          closeLabel: l10n.whatIfClose,
          onClose: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total(this.count, this.bytes);

  final int count;
  final int bytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Text(
      l10n.whatIfSelected(count, formatSize(l10n, bytes)),
      style: Theme.of(context).textTheme.titleMedium!
          .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
    );
  }
}

/// The total, the note and the two actions; the main action is last.
class _Actions extends StatelessWidget {
  const _Actions({
    required this.count,
    required this.bytes,
    required this.onTrash,
    required this.onDelete,
    this.closeLabel,
    this.onClose,
  });

  final int count;
  final int bytes;
  final VoidCallback? onTrash;
  final VoidCallback? onDelete;
  final String? closeLabel;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final size = formatSize(l10n, bytes);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.s8,
      children: [
        _Total(count, bytes),
        Text(
          l10n.whatIfTrashNote(size),
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: onDelete,
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.error,
            minimumSize: const Size.fromHeight(48),
          ),
          child: Text(
            l10n.whatIfDeleteButton(size),
            textAlign: TextAlign.center,
          ),
        ),
        FilledButton(
          onPressed: onTrash,
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          child: Text(l10n.whatIfTrashButton, textAlign: TextAlign.center),
        ),
        if (onClose != null)
          TextButton(onPressed: onClose, child: Text(closeLabel!)),
      ],
    );
  }
}
