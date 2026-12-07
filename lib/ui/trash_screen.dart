import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/results_view_model.dart';
import '../logic/trash_view_model.dart';
import 'history_screen.dart';
import 'limited_access_banner.dart';
import 'media_thumb.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';
import 'what_if_bar.dart';

/// S10 (SCREENS S10).
class TrashScreen extends StatelessWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<TrashViewModel>();
    final access = context.watch<MediaPermissionViewModel>();
    final denied =
        access.state == MediaPermission.denied ||
        access.state == MediaPermission.permanentlyDenied;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navTrash)),
      body: Column(
        children: [
          Expanded(child: _body(context, model, access, denied)),
          if (!denied &&
              model.status == TrashStatus.ready &&
              model.selectedCount > 0)
            WhatIfBar.inTrash(
              count: model.selectedCount,
              bytes: model.selectedBytes,
              onRestore: () => _run(context, delete: false),
              onDelete: () => _run(context, delete: true),
            ),
        ],
      ),
    );
  }

  Widget _body(
    BuildContext context,
    TrashViewModel model,
    MediaPermissionViewModel access,
    bool denied,
  ) {
    final l10n = AppLocalizations.of(context);
    return switch (model.status) {
      // Without access MediaStore shows only files KeepSift created, none of
      // what the user moved, so a list and total would mislead.
      _ when denied => StateView(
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
        itemBuilder: (context, i) {
          if (i == 0) return _Header(model);
          final item = model.items[i - 1];
          return _Row(
            item,
            selected: model.isSelected(item.id),
            onToggle: model.busy ? null : () => model.toggle(item.id),
          );
        },
      ),
    };
  }
}

/// Restores or deletes the selection through the system dialogs, then says
/// what happened; a dismissed first dialog says nothing (SCREENS S10).
Future<void> _run(BuildContext context, {required bool delete}) async {
  final model = context.read<TrashViewModel>();
  final results = context.read<ResultsViewModel>();
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final outcome = await (delete
      ? model.deleteSelected()
      : model.restoreSelected());
  final done = outcome.doneIds.length;
  if (done > 0) {
    if (delete) {
      // A photo another app moved to the trash may still be in a group on S04.
      results.removeItems(outcome.doneIds);
    } else {
      unawaited(results.reload());
    }
  }
  final message = switch ((done, outcome.failed)) {
    (0, 0) => null,
    // Not "nothing was deleted": a batch that threw may have deleted some.
    (0, _) => delete ? l10n.trashDeleteFailed : l10n.cleanupRestoreFailed,
    (_, 0) =>
      delete
          ? l10n.trashDeleted(done, formatSize(l10n, outcome.doneBytes))
          : l10n.cleanupRestored(done),
    (_, final left) =>
      delete
          ? l10n.cleanupDeletePartialTitle(done, left)
          : l10n.cleanupRestorePartial(done, left),
  };
  if (message != null) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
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
  const _Header(this.model);

  final TrashViewModel model;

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
            formatSize(l10n, model.heldBytes),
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
        CheckboxListTile(
          value: model.allSelected,
          onChanged: model.busy ? null : (_) => model.toggleAll(),
          title: Text(l10n.trashSelectAll),
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.item, {required this.selected, required this.onToggle});

  final TrashItem item;
  final bool selected;

  /// Null while a restore or delete runs.
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final size = formatSize(l10n, item.sizeBytes);
    final expires = item.expiresAtMillis;
    // One node for a screen reader: the name, the details and the checkbox.
    return MergeSemantics(
      child: InkWell(
        onTap: onToggle,
        child: ConstrainedBox(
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
                ExcludeFocus(
                  child: Checkbox(
                    value: selected,
                    onChanged: onToggle == null ? null : (_) => onToggle!(),
                    // As in the Select all tile, so the boxes line up; the
                    // whole row is the tap target.
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
