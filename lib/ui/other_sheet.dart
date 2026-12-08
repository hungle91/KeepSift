import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import 'theme.dart';

/// S08. Explains the "Other" row; scrolls at large text sizes.
Future<void> showOtherSheet(
  BuildContext context, {
  required int bytes,
  required bool audioMissing,
}) => showModalBottomSheet<void>(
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
    child: _OtherSheetBody(bytes: bytes, audioMissing: audioMissing),
  ),
);

class _OtherSheetBody extends StatelessWidget {
  const _OtherSheetBody({required this.bytes, required this.audioMissing});

  final int bytes;
  final bool audioMissing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    final access = context.watch<MediaPermissionViewModel>();
    final limited = access.state == MediaPermission.limited;
    final button = TextButton.styleFrom(minimumSize: const Size.fromHeight(48));
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.otherSheetTitle(formatSize(l10n, bytes)),
            style: theme.textTheme.titleLarge,
          ),
        ),
        Text(l10n.otherSheetIntro, style: theme.textTheme.bodyMedium),
        for (final item in [
          l10n.otherSheetApps,
          l10n.otherSheetSystem,
          l10n.otherSheetFiles,
        ])
          Padding(
            padding: const EdgeInsetsDirectional.only(start: Space.s8),
            child: Text(item, style: theme.textTheme.bodyMedium),
          ),
        Text(
          l10n.otherSheetNoListing,
          style: theme.textTheme.bodyMedium!.copyWith(color: muted),
        ),
        if (limited || audioMissing)
          Text(
            limited && audioMissing
                ? l10n.otherSheetLimitedWarning
                : limited
                ? l10n.otherSheetPhotosWarning
                : l10n.otherSheetAudioWarning,
            style: theme.textTheme.bodyMedium,
          ),
        if (limited)
          TextButton(
            onPressed: access.grant,
            style: button,
            child: Text(l10n.limitedAccessAllowAll),
          ),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          style: button,
          child: Text(l10n.otherSheetGotIt),
        ),
      ],
    );
  }
}
