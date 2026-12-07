import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/trash_view_model.dart';
import 'history_screen.dart';
import 'limited_access_banner.dart';
import 'media_thumb.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';

/// S10 (SCREENS S10). Read only: selecting, restoring and deleting come with #53.
class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<TrashViewModel>();
    final access = context.watch<MediaPermissionViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navTrash)),
      body: switch (model.status) {
        // Without access MediaStore shows only files KeepSift created, none of
        // what the user moved, so a list and total would mislead.
        _
            when access.state == MediaPermission.denied ||
                access.state == MediaPermission.permanentlyDenied =>
          StateView(
            icon: Icons.image,
            title: l10n.trashNoAccessTitle,
            body: l10n.trashNoAccessBody,
            actionLabel: l10n.homeNoAccessButton,
            onAction: access.grant,
          ),
        TrashStatus.loading => const Skeleton([
          (64, 1),
          (56, 1),
          (56, 1),
          (56, 1),
        ]),
        TrashStatus.failed => StateView(
          icon: Icons.warning,
          title: l10n.trashErrorTitle,
          body: l10n.trashErrorBody,
          actionLabel: l10n.retryButton,
          onAction: model.refresh,
        ),
        TrashStatus.empty => Column(
          children: [
            const Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                Space.s16,
                Space.s8,
                Space.s16,
                0,
              ),
              child: _AccessNote(),
            ),
            Expanded(
              child: StateView(
                icon: Icons.delete,
                title: l10n.trashEmptyTitle,
                body: l10n.trashEmptyBody,
                actionLabel: l10n.historyTitle,
                onAction: () => _openHistory(context),
                action: StateAction.text,
              ),
            ),
          ],
        ),
        TrashStatus.ready => ListView.builder(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Space.s16,
            Space.s8,
            Space.s16,
            Space.s16,
          ),
          itemCount: model.items.length + 1,
          itemBuilder: (context, i) =>
              i == 0 ? _Header(model.heldBytes) : _Row(model.items[i - 1]),
        ),
      },
    );
  }
}

void _openHistory(BuildContext context) =>
    Navigator.of(context).push(HistoryScreen.page());

/// G5 and the gap under it, both gone unless access is limited.
class _AccessNote extends StatelessWidget {
  const _AccessNote();

  @override
  Widget build(BuildContext context) {
    final limited =
        context.watch<MediaPermissionViewModel>().state ==
        MediaPermission.limited;
    if (!limited) return const SizedBox();
    return const Padding(
      padding: EdgeInsets.only(bottom: Space.s16),
      child: LimitedAccessBanner(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.heldBytes);

  final int heldBytes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _AccessNote(),
        Semantics(
          header: true,
          child: Text(
            formatSize(l10n, heldBytes),
            style: theme.textTheme.displaySmall!.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Text(
          l10n.trashHeldNote,
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Space.s8),
          child: TextButton(
            onPressed: () => _openHistory(context),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(l10n.historyTitle),
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.item);

  final TrashItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final size = formatSize(l10n, item.sizeBytes);
    final expires = item.expiresAtMillis;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.s4),
        child: Row(
          spacing: 12,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(Radii.sm),
              child: ColoredBox(
                color: theme.colorScheme.surfaceContainerHigh,
                child: SizedBox.square(
                  dimension: 56,
                  child: MediaImage(
                    item.id,
                    video: item.isVideo,
                    iconOnError: true,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name ??
                        (item.isVideo
                            ? l10n.trashItemVideo
                            : l10n.trashItemPhoto),
                    style: theme.textTheme.bodyLarge,
                  ),
                  Text(
                    expires == null
                        ? size
                        : l10n.trashItemDetails(
                            size,
                            daysLeft(expires, DateTime.now()),
                          ),
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
