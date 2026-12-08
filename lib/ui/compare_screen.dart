import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/format_size.dart';
import '../logic/results_view_model.dart';
import 'state_view.dart';
import 'theme.dart';

/// S06. Several [items] (the kept photo first) compare the kept photo, on top,
/// with one of the others below; one item is only viewed. With a [group] the
/// lower photo can be selected or made the kept one, through [ResultsViewModel].
class CompareScreen extends StatefulWidget {
  const CompareScreen({
    super.key,
    required this.items,
    this.initial = 0,
    this.group,
  }) : assert(items.length > 0);

  final List<MediaItem> items;
  final ResultGroup? group;

  /// Index into [items] of the photo shown below; the kept photo is never it.
  final int initial;

  static Route<void> page(
    List<MediaItem> items, {
    int initial = 0,
    ResultGroup? group,
  }) => MaterialPageRoute(
    settings: const RouteSettings(name: 'compare'),
    builder: (_) => CompareScreen(items: items, initial: initial, group: group),
  );

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  late final PageController _pages;
  late int _page;
  late Future<Uint8List?> _first;

  bool get _compare => widget.items.length > 1;

  @override
  void initState() {
    super.initState();
    _page = _compare
        ? (widget.initial - 1).clamp(0, widget.items.length - 2)
        : 0;
    _pages = PageController(initialPage: _page);
    _first = context.read<MediaRepository>().photo(widget.items.first.id);
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _step(int by) => _pages.animateToPage(
    _page + by,
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOut,
  );

  void _keepLower(ResultsViewModel model, ResultGroup group, MediaItem lower) {
    model.setKeeper(group, lower.id);
    _first = context.read<MediaRepository>().photo(lower.id);
    _pages.jumpToPage(0);
    setState(() => _page = 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final group = widget.group;
    final model = group == null ? null : context.watch<ResultsViewModel>();
    final items = widget.items;
    final others = _compare ? items.sublist(1) : items;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _compare
              ? l10n.compareTitle(_page + 2, items.length)
              : l10n.compareTitleSingle,
        ),
      ),
      body: FutureBuilder<Uint8List?>(
        future: _first,
        builder: (context, first) {
          // Comparing, the kept photo's own frame shows its error.
          if (!_compare &&
              first.connectionState == ConnectionState.done &&
              first.data == null) {
            return StateView(
              icon: Icons.warning,
              title: l10n.compareErrorTitle,
              body: l10n.compareErrorBody,
              actionLabel: l10n.compareBack,
              action: StateAction.outlined,
              onAction: () => Navigator.of(context).pop(),
            );
          }
          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      Space.s8,
                      Space.s16,
                      Space.s16,
                    ),
                    child: Column(
                      spacing: Space.s16,
                      children: [
                        if (_compare)
                          Expanded(
                            child: _Photo(
                              items.first,
                              keep: true,
                              bytes: _first,
                            ),
                          ),
                        Expanded(
                          child: PageView.builder(
                            controller: _pages,
                            itemCount: others.length,
                            onPageChanged: (i) => setState(() => _page = i),
                            itemBuilder: (_, i) => _Photo(
                              others[i],
                              showTime: _compare,
                              bytes: _compare ? null : _first,
                              selected: model?.isSelected(others[i].id),
                              selectLabel: l10n.groupSelectPhoto(
                                _compare ? i + 2 : 1,
                              ),
                              onToggle: model == null || !_compare
                                  ? null
                                  : () => model.toggle(others[i].id),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (_compare)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      Space.s8,
                      Space.s16,
                      Space.s16,
                    ),
                    child: Row(
                      spacing: Space.s8,
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: _page > 0 ? () => _step(-1) : null,
                            child: Text(l10n.comparePrevious),
                          ),
                        ),
                        Expanded(
                          child: TextButton(
                            onPressed: _page < others.length - 1
                                ? () => _step(1)
                                : null,
                            child: Text(l10n.compareNext),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (_compare && model != null)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      0,
                      Space.s16,
                      Space.s16,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () =>
                            _keepLower(model, group!, others[_page]),
                        child: Text(l10n.compareKeepLower),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// A zoomable photo with its details underneath.
class _Photo extends StatefulWidget {
  const _Photo(
    this.item, {
    this.keep = false,
    this.showTime = true,
    this.bytes,
    this.selected,
    this.selectLabel,
    this.onToggle,
  });

  final MediaItem item;
  final bool keep;

  /// A photo compared by time of day; a lone photo shows its date.
  final bool showTime;

  /// Already requested by the screen, which needs the result itself.
  final Future<Uint8List?>? bytes;

  /// The checkbox beside the details; absent without [onToggle].
  final bool? selected;
  final String? selectLabel;
  final VoidCallback? onToggle;

  @override
  State<_Photo> createState() => _PhotoState();
}

class _PhotoState extends State<_Photo> {
  late Future<Uint8List?> _bytes;
  final _zoom = TransformationController();
  var _zoomed = false;

  @override
  void initState() {
    super.initState();
    _bytes = _load();
    _zoom.addListener(() {
      final zoomed = _zoom.value.getMaxScaleOnAxis() > 1;
      if (zoomed != _zoomed) setState(() => _zoomed = zoomed);
    });
  }

  Future<Uint8List?> _load() =>
      widget.bytes ?? context.read<MediaRepository>().photo(widget.item.id);

  @override
  void didUpdateWidget(_Photo old) {
    super.didUpdateWidget(old);
    if (old.item.id != widget.item.id) _bytes = _load();
  }

  @override
  void dispose() {
    _zoom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final item = widget.item;
    final when = DateTime.fromMillisecondsSinceEpoch(item.dateMillis);
    final size = formatSize(l10n, item.sizeBytes);
    final info = widget.showTime
        ? l10n.compareInfoTime(item.width, item.height, size, when)
        : l10n.compareInfoDate(item.width, item.height, size, when);
    return Column(
      spacing: Space.s8,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(Radii.md),
            child: ColoredBox(
              color: scheme.surfaceContainerHigh,
              child: SizedBox.expand(
                child: FutureBuilder<Uint8List?>(
                  future: _bytes,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return Semantics(
                        label: l10n.loadingLabel,
                        container: true,
                        child: const SizedBox.expand(),
                      );
                    }
                    final bytes = snapshot.data;
                    if (bytes == null) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 200),
                          child: StateView(
                            icon: Icons.warning,
                            title: l10n.compareErrorTitle,
                            body: l10n.compareErrorBody,
                            actionLabel: l10n.compareBack,
                            action: StateAction.outlined,
                            onAction: () => Navigator.of(context).pop(),
                          ),
                        ),
                      );
                    }
                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        InteractiveViewer(
                          transformationController: _zoom,
                          maxScale: 5,
                          panEnabled: _zoomed,
                          child: Semantics(
                            image: true,
                            label: widget.keep
                                ? l10n.thumbKeep
                                : l10n.compareTitleSingle,
                            child: Image.memory(
                              bytes,
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                              excludeFromSemantics: true,
                            ),
                          ),
                        ),
                        if (widget.keep)
                          PositionedDirectional(
                            start: Space.s4,
                            bottom: Space.s4,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: scheme.tertiaryContainer,
                                borderRadius: BorderRadius.circular(Radii.sm),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: Space.s8,
                                  vertical: 2,
                                ),
                                child: Text(
                                  l10n.thumbKeep,
                                  style: theme.textTheme.labelMedium!.copyWith(
                                    color: scheme.onTertiaryContainer,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                info,
                style: theme.textTheme.bodyMedium!.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            if (widget.onToggle != null)
              SizedBox.square(
                dimension: 48,
                child: Checkbox(
                  value: widget.selected ?? false,
                  onChanged: (_) => widget.onToggle!(),
                  semanticLabel: widget.selectLabel,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
