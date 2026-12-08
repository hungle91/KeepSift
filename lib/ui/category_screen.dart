import 'dart:async';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/category_view_model.dart';
import '../logic/cleanup_view_model.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import 'cleanup_screen.dart';
import 'compare_screen.dart';
import 'limited_access_banner.dart';
import 'media_thumb.dart';
import 'skeleton.dart';
import 'state_view.dart';
import 'theme.dart';
import 'what_if_bar.dart';

/// Items of the list still ahead of the user when the next page is asked for.
const _prefetch = 20;

/// S07 for photos, videos or audio (SCREENS S07). Audio is view only: it asks
/// for audio access when it opens and has no selection.
class CategoryScreen extends StatefulWidget {
  const CategoryScreen(this.kind, {super.key});

  final CategoryKind kind;

  static Route<void> page(CategoryKind kind) => MaterialPageRoute(
    settings: const RouteSettings(name: 'category'),
    builder: (_) => CategoryScreen(kind),
  );

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with WidgetsBindingObserver {
  late final CategoryViewModels _models = context.read<CategoryViewModels>();
  late final CategoryViewModel _model = _models.of(widget.kind);
  late final _audio = widget.kind == CategoryKind.audio;
  late final MediaPermissionViewModel _access = _audio
      ? _models.audioAccess
      : context.read<MediaPermissionViewModel>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh(ask: true));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  /// Audio is read only with audio access; [ask] puts the system dialog up
  /// once while access is plainly denied.
  void _refresh({bool ask = false}) => unawaited(_read(ask));

  Future<void> _read(bool ask) async {
    if (!mounted) return;
    if (_audio) {
      await _access.refresh();
      if (ask && _access.state == MediaPermission.denied) {
        await _access.grant();
      }
      if (_access.state != MediaPermission.granted) {
        // A failed read leaves no state; grey blocks would then stay forever.
        if (mounted && !_accessUnknown) setState(() => _accessUnknown = true);
        return;
      }
    }
    if (mounted) await _model.refresh();
  }

  /// Audio access could not be read; shown as not allowed.
  var _accessUnknown = false;

  Future<void> _grantAudio() async {
    await _access.grant();
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = switch (widget.kind) {
      CategoryKind.image => l10n.categoryImages,
      CategoryKind.video => l10n.categoryVideos,
      CategoryKind.audio => l10n.categoryAudio,
    };
    return ListenableBuilder(
      listenable: Listenable.merge([_model, _access]),
      builder: (context, _) {
        final denied =
            _access.state == MediaPermission.denied ||
            _access.state == MediaPermission.permanentlyDenied ||
            _audio && _access.state == null && _accessUnknown;
        final ready = !denied && _model.status == CategoryStatus.ready;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              ready
                  ? l10n.categoryTitle(
                      name,
                      formatSize(l10n, _model.totalBytes),
                    )
                  : name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          body: Column(
            children: [
              Expanded(child: _body(context, denied)),
              if (ready && _model.selectedCount > 0)
                WhatIfBar(
                  count: _model.selectedCount,
                  bytes: _model.selectedBytes,
                  onTrash: () =>
                      runCategoryCleanup(context, CleanupAction.trash, _model),
                  onDelete: () => runCategoryCleanup(
                    context,
                    CleanupAction.deletePermanently,
                    _model,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _body(BuildContext context, bool denied) {
    final l10n = AppLocalizations.of(context);
    return switch (_model.status) {
      // Without access MediaStore shows only files KeepSift created, so a
      // list and total would mislead.
      _ when denied && _audio => StateView(
        icon: Icons.audiotrack,
        title: l10n.categoryAudioNoAccessTitle,
        body: l10n.categoryAudioNoAccessBody,
        actionLabel: l10n.homeNoAccessButton,
        onAction: _grantAudio,
      ),
      _ when denied => StateView(
        icon: Icons.image,
        title: l10n.trashNoAccessTitle,
        body: l10n.categoryNoAccessBody,
        actionLabel: l10n.homeNoAccessButton,
        onAction: _access.grant,
      ),
      CategoryStatus.loading => const Skeleton([
        (20, 1),
        (56, 1),
        (56, 1),
        (56, 1),
        (56, 1),
      ]),
      CategoryStatus.failed => StateView(
        icon: Icons.warning,
        title: l10n.categoryErrorTitle,
        body: l10n.categoryErrorBody,
        actionLabel: l10n.retryButton,
        onAction: _model.refresh,
      ),
      CategoryStatus.empty => Column(
        children: [
          // Limited access covers photos and videos, never audio.
          if (!_audio)
            const Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                Space.s16,
                Space.s8,
                Space.s16,
                Space.s8,
              ),
              child: LimitedAccessBanner(),
            ),
          Expanded(
            child: switch (widget.kind) {
              CategoryKind.image => StateView(
                icon: Icons.image,
                title: l10n.categoryEmptyPhotosTitle,
                body: l10n.categoryEmptyPhotosBody,
              ),
              CategoryKind.video => StateView(
                icon: Icons.play_arrow,
                title: l10n.categoryEmptyVideosTitle,
                body: l10n.categoryEmptyVideosBody,
              ),
              CategoryKind.audio => StateView(
                icon: Icons.audiotrack,
                title: l10n.categoryEmptyAudioTitle,
                body: l10n.categoryEmptyAudioBody,
              ),
            },
          ),
        ],
      ),
      CategoryStatus.ready => _list(context),
    };
  }

  Widget _list(BuildContext context) {
    final items = _model.items;
    final footer = _model.hasMore || _model.moreFailed ? 1 : 0;
    return ListView.builder(
      padding: const EdgeInsetsDirectional.fromSTEB(
        Space.s16,
        Space.s8,
        Space.s16,
        Space.s16,
      ),
      itemCount: items.length + 1 + footer,
      itemBuilder: (context, i) {
        if (i == 0) return _Header(banner: !_audio);
        if (i > items.length) return _Footer(_model);
        final index = i - 1;
        if (index >= items.length - _prefetch &&
            _model.hasMore &&
            !_model.moreFailed) {
          WidgetsBinding.instance.addPostFrameCallback(
            (_) => unawaited(_model.loadMore()),
          );
        }
        final item = items[index];
        return _Row(
          item,
          kind: widget.kind,
          selected: _model.isSelected(item.media.id),
          onToggle: () => _model.toggle(item.media.id),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.banner});

  final bool banner;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (banner)
          const Padding(
            padding: EdgeInsets.only(bottom: Space.s8),
            child: LimitedAccessBanner(),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Space.s8),
          child: Text(
            AppLocalizations.of(context).categorySortNote,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer(this.model);

  final CategoryViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (model.moreFailed) {
      return Column(
        children: [
          Text(l10n.categoryMoreFailed, textAlign: TextAlign.center),
          TextButton(
            onPressed: model.loadMore,
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(l10n.retryButton),
          ),
        ],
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

class _Row extends StatelessWidget {
  const _Row(
    this.item, {
    required this.kind,
    required this.selected,
    required this.onToggle,
  });

  final CategoryItem item;
  final CategoryKind kind;
  final bool selected;
  final VoidCallback onToggle;

  Future<void> _open(BuildContext context) async {
    final media = item.media;
    if (kind == CategoryKind.image) {
      unawaited(Navigator.of(context).push(CompareScreen.page([media])));
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).categoryOpenFailed;
    var opened = false;
    try {
      opened = await context.read<MediaRepository>().openMedia(media.id, kind);
    } catch (_) {
      // A bridge error reads as no app to open it.
    }
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final media = item.media;
    final name =
        item.name ??
        switch (kind) {
          CategoryKind.image => l10n.trashItemPhoto,
          CategoryKind.video => l10n.trashItemVideo,
          CategoryKind.audio => l10n.categoryAudio,
        };
    final date = DateFormat.yMd(l10n.localeName)
        .format(DateTime.fromMillisecondsSinceEpoch(media.dateMillis));
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => _open(context),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 72),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.s8),
                child: Row(
                  spacing: 12,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(Radii.sm),
                      child: ColoredBox(
                        color: theme.colorScheme.surfaceContainerHigh,
                        child: SizedBox.square(
                          dimension: 56,
                          child: kind == CategoryKind.audio
                              ? Icon(
                                  Icons.audiotrack,
                                  color: theme.colorScheme.onSurfaceVariant,
                                )
                              : MediaImage(
                                  media.id,
                                  video: kind == CategoryKind.video,
                                  iconOnError: true,
                                ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // An isolate keeps the dot of the extension in place in RTL.
                          Text(
                            '\u{2066}$name\u{2069}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyLarge,
                          ),
                          Text(
                            l10n.categoryItemDetails(
                              formatSize(l10n, media.sizeBytes),
                              date,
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
            ),
          ),
        ),
        // Audio cannot be cleaned up yet (#126).
        if (kind != CategoryKind.audio)
          Checkbox(
            value: selected,
            onChanged: (_) => onToggle(),
            semanticLabel: l10n.categorySelectItem(name),
          ),
      ],
    );
  }
}
