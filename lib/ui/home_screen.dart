import 'dart:async';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/storage_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/compress_run_view_model.dart';
import '../logic/entitlement_view_model.dart';
import '../logic/format_size.dart';
import '../logic/home_view_model.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/other_bytes.dart';
import '../logic/scan_stage_name.dart';
import '../logic/scan_view_model.dart';
import '../logic/trash_view_model.dart';
import 'app_shell.dart';
import 'category_row.dart';
import 'category_screen.dart';
import 'compress_run_screen.dart';
import 'compress_screen.dart';
import 'limited_access_banner.dart';
import 'other_sheet.dart';
import 'pro_screen.dart';
import 'results_screen.dart';
import 'scan_screen.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'status_banner.dart';
import 'storage_ruler.dart';
import 'suggestion_card.dart';
import 'theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (context) =>
        HomeViewModel(context.read<StorageRepository>())..load(),
    child: const _HomeBody(),
  );
}

class _HomeBody extends StatefulWidget {
  const _HomeBody();

  @override
  State<_HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<_HomeBody> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<TrashViewModel>().refresh(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<HomeViewModel>().load();
      unawaited(context.read<TrashViewModel>().refresh());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<HomeViewModel>();
    final summary = model.summary;
    // With no figures at all the retry button is the screen's one filled button.
    final noFigures = summary == null && model.failed;
    final scanning = context.select<ScanViewModel, bool>((m) => m.running);
    final trashHeld = context.select<TrashViewModel, bool>(
      (m) => m.items.isNotEmpty,
    );
    final access = context.watch<MediaPermissionViewModel>().state;
    final noAccess =
        access == MediaPermission.denied ||
        access == MediaPermission.permanentlyDenied;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                if (summary != null && noAccess) ...[
                  SliverPadding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      Space.s8,
                      Space.s16,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: _Figures(summary, ruler: false),
                    ),
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: StateView(
                      icon: Icons.image,
                      title: l10n.homeNoAccessTitle,
                      body: l10n.homeNoAccessBody,
                      actionLabel: l10n.homeNoAccessButton,
                      onAction: context.read<MediaPermissionViewModel>().grant,
                    ),
                  ),
                ] else if (summary != null)
                  SliverPadding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      Space.s8,
                      Space.s16,
                      Space.s16,
                    ),
                    sliver: SliverList.list(
                      children: [
                        const _ScanningCard(),
                        const _LimitedAccess(),
                        if (model.failed) ...[
                          StatusBanner(
                            message: l10n.storageErrorBanner,
                            actionLabel: l10n.retryButton,
                            onAction: model.load,
                          ),
                          const SizedBox(height: Space.s16),
                        ],
                        _Figures(summary),
                        const SizedBox(height: Space.s16),
                        _Categories(summary),
                        if (summary.audioBytes == null) const _AudioNote(),
                        const _ScanSuggestion(),
                        if (trashHeld && !scanning) const _TrashSuggestion(),
                        const _Tools(),
                      ],
                    ),
                  )
                else if (noFigures)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: StateView(
                      icon: Icons.error,
                      title: l10n.storageErrorTitle,
                      body: l10n.storageErrorBody,
                      actionLabel: l10n.retryButton,
                      onAction: model.load,
                    ),
                  )
                else
                  const SliverToBoxAdapter(
                    child: Skeleton([(44, 0.7), (16, 1), (232, 1), (76, 1)]),
                  ),
              ],
            ),
          ),
          if (summary != null && access != null && !noAccess)
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Space.s16,
                  Space.s8,
                  Space.s16,
                  Space.s16,
                ),
                child: FilledButton(
                  onPressed: () {
                    final scan = context.read<ScanViewModel>();
                    if (!scan.running) unawaited(scan.start());
                    Navigator.of(context).push(ScanScreen.page());
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                    textStyle: Theme.of(context).textTheme.titleMedium,
                  ),
                  child: Text(
                    scanning ? l10n.viewProgressButton : l10n.scanButton,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Figures extends StatelessWidget {
  const _Figures(this.summary, {this.ruler = true});

  final StorageSummary summary;
  final bool ruler;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<CategoryColors>()!;
    String size(int bytes) => formatSize(l10n, bytes);
    final audio = summary.audioBytes;
    final other = otherBytes(summary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.storageFree(size(summary.freeBytes)),
            style: theme.textTheme.displaySmall!.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        Text(
          l10n.storageUsed(
            size(summary.totalBytes - summary.freeBytes),
            size(summary.totalBytes),
          ),
          style: theme.textTheme.bodyMedium!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (ruler) ...[
          const SizedBox(height: 12),
          StorageRuler(
            label: l10n.rulerLabel(
              size(summary.imageBytes),
              size(summary.videoBytes),
              audio == null ? l10n.rulerAudioNotMeasured : size(audio),
              size(other),
              size(summary.freeBytes),
            ),
            segments: [
              RulerSegment(summary.imageBytes, colors.image),
              RulerSegment(summary.videoBytes, colors.video),
              RulerSegment(audio ?? 0, colors.audio),
              RulerSegment(other, colors.other),
              RulerSegment(summary.freeBytes, colors.free),
            ],
          ),
        ],
      ],
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories(this.summary);

  final StorageSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).extension<CategoryColors>()!;
    final audio = summary.audioBytes;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CategoryRow(
              color: colors.image,
              label: l10n.categoryImages,
              value: formatSize(l10n, summary.imageBytes),
              onTap: () =>
                  Navigator.of(context)
                      .push(CategoryScreen.page(CategoryKind.image)),
            ),
            CategoryRow(
              color: colors.video,
              label: l10n.categoryVideos,
              value: formatSize(l10n, summary.videoBytes),
              onTap: () =>
                  Navigator.of(context)
                      .push(CategoryScreen.page(CategoryKind.video)),
            ),
            CategoryRow(
              color: colors.audio,
              label: l10n.categoryAudio,
              value: audio == null
                  ? l10n.categoryNoPermission
                  : formatSize(l10n, audio),
              onTap: () async {
                await Navigator.of(context)
                    .push(CategoryScreen.page(CategoryKind.audio));
                // S07 may have been granted audio access.
                if (context.mounted) await context.read<HomeViewModel>().load();
              },
            ),
            CategoryRow(
              color: colors.other,
              label: l10n.categoryOther,
              value: formatSize(l10n, otherBytes(summary)),
              info: true,
              onTap: () => showOtherSheet(
                context,
                bytes: otherBytes(summary),
                audioMissing: audio == null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AudioNote extends StatelessWidget {
  const _AudioNote();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Space.s8),
      child: Text(
        AppLocalizations.of(context).audioNotGrantedNote,
        style: theme.textTheme.bodySmall!.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// The banner and the gap under it, both gone once access is complete.
class _LimitedAccess extends StatelessWidget {
  const _LimitedAccess();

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

/// Shown on top while a scan runs, also when S03 was left.
class _ScanningCard extends StatelessWidget {
  const _ScanningCard();

  @override
  Widget build(BuildContext context) {
    final scan = context.watch<ScanViewModel>();
    if (!scan.running) return const SizedBox();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final progress = scan.progress;
    final known = progress != null && progress.total > 0;
    final number = NumberFormat.decimalPattern(l10n.localeName).format;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.s16),
      child: Semantics(
        liveRegion: true,
        child: Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: theme.colorScheme.surfaceContainerLow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Radii.md),
          ),
          child: Padding(
            padding: const EdgeInsets.all(Space.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Space.s8,
              children: [
                Text(l10n.scanTitle, style: theme.textTheme.titleMedium),
                Text(
                  known
                      ? l10n.scanNotificationProgress(
                          scanStageName(l10n, progress.stage),
                          number(progress.done),
                          number(progress.total),
                        )
                      : l10n.scanPreparing,
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                ScanBar(
                  label: l10n.scanProgressLabel,
                  value: known
                      ? (progress.done / progress.total).clamp(0, 1)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The scan result card, or an info card when nothing was scanned or found.
/// Until the stored result is known nothing shows.
class _ScanSuggestion extends StatelessWidget {
  const _ScanSuggestion();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scan = context.watch<ScanViewModel>();
    final result = scan.result;
    final Widget card;
    if (scan.running) {
      return const SizedBox();
    } else if (result != null && scan.duplicateGroups.isNotEmpty) {
      card = SuggestionCard(
        title: l10n.suggestionDuplicatesTitle(
          scan.duplicateGroups.length,
          formatSize(l10n, scan.duplicateBytes),
        ),
        body: l10n.suggestionDuplicatesBody,
        onTap: () => Navigator.of(context).push(ResultsScreen.page()),
      );
    } else if (result != null) {
      card = _InfoCard(l10n.noDuplicatesTitle, l10n.noDuplicatesBody);
    } else if (scan.resultLoaded) {
      card = _InfoCard(l10n.neverScannedTitle, l10n.neverScannedBody);
    } else {
      return const SizedBox();
    }
    return Padding(
      padding: const EdgeInsets.only(top: Space.s16),
      child: card,
    );
  }
}

class _TrashSuggestion extends StatelessWidget {
  const _TrashSuggestion();

  @override
  Widget build(BuildContext context) {
    final trash = context.watch<TrashViewModel>();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Space.s16),
      child: SuggestionCard(
        title: l10n.suggestionTrashTitle(formatSize(l10n, trash.heldBytes)),
        body: l10n.suggestionTrashBody,
        outlined: true,
        onTap: () => AppShell.select(context, AppShell.trashTab),
      ),
    );
  }
}

/// G4: the tools of the app. Compression is Pro; Free sees "Pro" and gets S16.
class _Tools extends StatelessWidget {
  const _Tools();

  Future<void> _open(BuildContext context, bool pro) async {
    final navigator = Navigator.of(context);
    final run = context.read<CompressRunViewModel>();
    // S16 pops true when Pro is on as the user leaves it.
    if (!pro && !(await navigator.push(ProScreen.page()) ?? false)) return;
    unawaited(navigator.push(CompressScreen.page()));
    // A run going on or a result to act on comes first (SCREENS S13).
    if (CompressRunScreen.shows(run)) {
      unawaited(navigator.push(CompressRunScreen.page()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final pro = context.watch<EntitlementViewModel?>()?.isPro ?? false;
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.only(top: Space.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Space.s8,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.homeToolsTitle,
              style: theme.textTheme.titleSmall!.copyWith(color: muted),
            ),
          ),
          Card(
            elevation: 0,
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            color: theme.colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Radii.md),
            ),
            child: InkWell(
              onTap: () => _open(context, pro),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.s16,
                    vertical: Space.s4,
                  ),
                  child: Row(
                    spacing: 12,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.compressTitle,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                      if (!pro)
                        Text(
                          l10n.proColPro,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: muted,
                          ),
                        ),
                      Icon(Icons.chevron_right, color: muted),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.title, this.body);

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Space.s16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Space.s8,
          children: [
            Text(title, style: theme.textTheme.titleMedium),
            Text(
              body,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
