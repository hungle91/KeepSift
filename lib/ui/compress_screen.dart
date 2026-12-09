import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/compress_repository.dart';
import '../data/core_api.g.dart';
import '../data/permission_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/compress_view_model.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/scan_view_model.dart';
import 'media_thumb.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'status_banner.dart';
import 'theme.dart';

/// Photos of the list still ahead of the user when the next page is asked for.
const _prefetch = 20;

/// S12: pick photos and a level, see the estimate, start compressing
/// (SCREENS S12). Free never gets here: S02 opens S16 instead.
class CompressScreen extends StatelessWidget {
  const CompressScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'compress'),
    builder: (_) => const CompressScreen(),
  );

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (context) => CompressViewModel(
      context.read<CompressRepository>(),
      context.read<PermissionRepository>(),
      context.read<MediaPermissionViewModel>(),
    ),
    child: const _CompressView(),
  );
}

class _CompressView extends StatefulWidget {
  const _CompressView();

  @override
  State<_CompressView> createState() => _CompressViewState();
}

class _CompressViewState extends State<_CompressView>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(context.read<CompressViewModel>().open(ask: true));
    });
  }

  // The user may have allowed the location in settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(context.read<CompressViewModel>().readLocation());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<CompressViewModel>();
    final showActions =
        model.status == CompressStatus.ready &&
        model.tab == CompressTab.notCompressed &&
        model.candidates.isNotEmpty;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.compressTitle)),
      body: Column(
        children: [
          Expanded(child: _body(context, model)),
          if (showActions) _Actions(model),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, CompressViewModel model) {
    final l10n = AppLocalizations.of(context);
    return switch (model.status) {
      CompressStatus.loading => const Skeleton([
        (48, 1),
        (20, 1),
        (40, 0.6),
        (104, 1),
        (104, 1),
      ]),
      CompressStatus.failed => StateView(
        icon: Icons.warning,
        title: l10n.compressErrorTitle,
        body: l10n.compressErrorBody,
        actionLabel: l10n.retryButton,
        onAction: model.refresh,
      ),
      CompressStatus.ready
          when model.candidates.isEmpty && !model.hasCompressed =>
        StateView(
          icon: Icons.image,
          title: l10n.compressEmptyTitle,
          body: l10n.compressEmptyBody,
        ),
      CompressStatus.ready
          when model.candidates.isEmpty &&
              model.tab == CompressTab.notCompressed =>
        Column(
          children: [
            const _Chips(),
            Expanded(
              child: StateView(
                icon: Icons.check_circle,
                title: l10n.compressAllDoneTitle,
                body: l10n.compressAllDoneBody,
                actionLabel: l10n.compressViewDone,
                action: StateAction.outlined,
                onAction: () => model.setTab(CompressTab.compressed),
              ),
            ),
          ],
        ),
      CompressStatus.ready => const _Grid(),
    };
  }
}

class _Chips extends StatelessWidget {
  const _Chips();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<CompressViewModel>();
    if (!model.hasCompressed) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.s16),
      child: Semantics(
        container: true,
        label: l10n.compressFilterLabel,
        child: Wrap(
          spacing: Space.s8,
          children: [
            FilterChip(
              label: Text(l10n.compressFilterNot),
              selected: model.tab == CompressTab.notCompressed,
              showCheckmark: false,
              onSelected: (_) => model.setTab(CompressTab.notCompressed),
            ),
            FilterChip(
              label: Text(l10n.compressFilterDone),
              selected: model.tab == CompressTab.compressed,
              showCheckmark: false,
              onSelected: (_) => model.setTab(CompressTab.compressed),
            ),
          ],
        ),
      ),
    );
  }
}

class _Grid extends StatelessWidget {
  const _Grid();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final model = context.watch<CompressViewModel>();
    final done = model.tab == CompressTab.compressed;
    final items = done ? model.compressed : model.candidates;
    final muted = theme.textTheme.bodyMedium!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Space.s16,
            Space.s8,
            Space.s16,
            0,
          ),
          sliver: SliverList.list(
            children: [
              if (model.locationMissing) ...[
                StatusBanner(
                  message: l10n.compressNoLocation,
                  actionLabel: l10n.compressAllow,
                  onAction: model.allowLocation,
                ),
                const SizedBox(height: Space.s8),
              ],
              if (!done) ...[
                Semantics(
                  container: true,
                  label: l10n.compressLevelLabel,
                  child: SegmentedButton<CompressLevel>(
                    showSelectedIcon: false,
                    expandedInsets: EdgeInsets.zero,
                    style: const ButtonStyle(
                      minimumSize: WidgetStatePropertyAll(Size(0, 48)),
                    ),
                    segments: [
                      ButtonSegment(
                        value: CompressLevel.safe,
                        label: Text(l10n.compressLevelSafe),
                      ),
                      ButtonSegment(
                        value: CompressLevel.balanced,
                        label: Text(l10n.compressLevelBalanced),
                      ),
                      ButtonSegment(
                        value: CompressLevel.max,
                        label: Text(l10n.compressLevelMax),
                      ),
                    ],
                    selected: {model.level},
                    onSelectionChanged: (s) => model.setLevel(s.first),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.s8),
                  child: Text(switch (model.level) {
                    CompressLevel.safe => l10n.compressDescSafe,
                    CompressLevel.balanced => l10n.compressDescBalanced,
                    CompressLevel.max => l10n.compressDescMax,
                  }, style: muted),
                ),
              ],
            ],
          ),
        ),
        const SliverToBoxAdapter(child: _Chips()),
        if (done)
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.s16,
              vertical: Space.s8,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(l10n.compressDoneNote, style: muted),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            Space.s16,
            Space.s8,
            Space.s16,
            Space.s16,
          ),
          sliver: SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: Space.s8,
              crossAxisSpacing: Space.s8,
            ),
            itemCount: items.length,
            itemBuilder: (context, i) {
              if (i >= items.length - _prefetch &&
                  model.hasMore &&
                  !model.moreFailed) {
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) => unawaited(model.loadMore()),
                );
              }
              final item = items[i];
              if (done) {
                return MediaThumb(
                  mediaId: item.id,
                  dimension: double.infinity,
                  badge: l10n.compressBadge,
                  label: l10n.compressPhotoDone(i + 1),
                  onTap: null,
                );
              }
              final picked = model.isSelected(item.id);
              return MediaThumb(
                mediaId: item.id,
                dimension: double.infinity,
                selected: picked,
                label: l10n.thumbLabel(i + 1, picked ? 'selected' : 'none'),
                onTap: () => model.toggle(item.id),
              );
            },
          ),
        ),
        if (model.hasMore || model.moreFailed)
          SliverToBoxAdapter(child: _Footer(model)),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer(this.model);

  final CompressViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (model.moreFailed) {
      return TextButton(
        onPressed: model.loadMore,
        style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
        child: Text(l10n.retryButton),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(Space.s16),
      child: Center(
        child: CircularProgressIndicator(semanticsLabel: l10n.loadingLabel),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions(this.model);

  final CompressViewModel model;

  Future<void> _start(BuildContext context) async {
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    switch (await model.start()) {
      case StartResult.started:
        await navigator.push(CompressRunScreen.page());
        unawaited(model.refresh());
      case StartResult.busy:
        messenger.showSnackBar(SnackBar(content: Text(l10n.compressBusy)));
      case StartResult.failed:
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.compressStartFailed)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scanning = context.select<ScanViewModel, bool>((m) => m.running);
    final muted = theme.textTheme.bodyMedium!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final estimate = model.estimate;
    final ready =
        model.estimateState == EstimateState.ready && estimate != null;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          Space.s16,
          Space.s8,
          Space.s16,
          Space.s16,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.s8,
          children: [
            switch (model.estimateState) {
              EstimateState.none => Text(l10n.compressPick, style: muted),
              EstimateState.loading => Semantics(
                liveRegion: true,
                child: Text(l10n.compressEstimating, style: muted),
              ),
              EstimateState.failed => StatusBanner(
                message: l10n.compressEstimateFailed,
                actionLabel: l10n.retryButton,
                onAction: model.retryEstimate,
              ),
              EstimateState.ready => Text(
                l10n.compressEstimate(
                  formatSize(l10n, estimate!.bytesBefore),
                  formatSize(l10n, estimate.bytesAfter),
                ),
                style: theme.textTheme.titleMedium,
              ),
            },
            if (ready) Text(l10n.compressKept, style: muted),
            if (scanning) Text(l10n.compressScanning, style: muted),
            FilledButton(
              onPressed: ready && !scanning ? () => _start(context) : null,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                textStyle: theme.textTheme.titleMedium,
              ),
              child: Text(
                model.selectedCount == 0
                    ? l10n.compressTitle
                    : l10n.compressButton(model.selectedCount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Stands in for S13 (#95) until it exists: compression already runs when this opens.
class CompressRunScreen extends StatelessWidget {
  const CompressRunScreen({super.key});

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: 'compress-run'),
    builder: (_) => const CompressRunScreen(),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(AppLocalizations.of(context).compressTitle)),
    body: const Padding(
      padding: EdgeInsets.all(Space.s16),
      child: LinearProgressIndicator(),
    ),
  );
}
