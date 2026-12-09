import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/media_repository.dart';
import '../l10n/app_localizations.dart';
import 'theme.dart';

const _tile = 104.0;

/// C06. Selection shows as a check and a thicker border, never by color alone.
class MediaThumb extends StatelessWidget {
  const MediaThumb({
    super.key,
    required this.mediaId,
    required this.label,
    required this.onTap,
    this.keep = false,
    this.badge,
    this.dimension = _tile,
    this.selected = false,
  });

  final int mediaId;
  final String label;

  /// Null makes the tile plain, not a button.
  final VoidCallback? onTap;
  final bool keep;

  /// Replaces the text of [keep] on the label at the corner.
  final String? badge;

  /// The side; `double.infinity` fills the cell a grid gives it.
  final double dimension;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final corner =
        badge ?? (keep ? AppLocalizations.of(context).thumbKeep : null);
    return _Tile(
      label: label,
      onTap: onTap,
      selected: selected,
      dimension: dimension,
      child: Stack(
        fit: StackFit.expand,
        children: [
          MediaImage(mediaId),
          if (corner != null)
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
                    corner,
                    style: Theme.of(context).textTheme.labelMedium!
                        .copyWith(color: scheme.onTertiaryContainer),
                  ),
                ),
              ),
            ),
          if (selected)
            PositionedDirectional(
              end: Space.s4,
              top: Space.s4,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check, size: 16, color: scheme.onPrimary),
              ),
            ),
        ],
      ),
    );
  }
}

/// The last tile of a group card: "+N" photos more, which opens the group.
class MoreThumb extends StatelessWidget {
  const MoreThumb({
    super.key,
    required this.count,
    required this.label,
    required this.onTap,
  });

  final int count;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _Tile(
      label: label,
      onTap: onTap,
      selected: false,
      child: Center(
        child: Text(
          '+$count',
          style: theme.textTheme.titleLarge!.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.onTap,
    required this.selected,
    required this.child,
    this.dimension = _tile,
  });

  final String label;
  final VoidCallback? onTap;
  final bool selected;
  final Widget child;
  final double dimension;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(Radii.sm);
    return Semantics(
      button: onTap != null,
      image: onTap == null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: SizedBox.square(
        dimension: dimension,
        child: Material(
          color: scheme.surfaceContainerHigh,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Ink(
              decoration: BoxDecoration(
                borderRadius: radius,
                border: Border.all(
                  color: selected ? scheme.primary : scheme.outlineVariant,
                  width: selected ? 3 : 1,
                ),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Audio files have no picture; this stands in for one (DESIGN_SYSTEM).
const audioIcon = Icons.audiotrack;

/// The 56 dp picture at the start of a list row (S07, S10): the thumbnail of a
/// photo or video, the audio icon for audio, which has none.
class ListThumb extends StatelessWidget {
  const ListThumb(this.mediaId, this.kind, {super.key});

  final int mediaId;
  final CategoryKind kind;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(Radii.sm),
      child: ColoredBox(
        color: scheme.surfaceContainerHigh,
        child: SizedBox.square(
          dimension: 56,
          child: kind == CategoryKind.audio
              ? Icon(audioIcon, color: scheme.onSurfaceVariant)
              : MediaImage(
                  mediaId,
                  video: kind == CategoryKind.video,
                  iconOnError: true,
                ),
        ),
      ),
    );
  }
}

/// What a list row calls an item MediaStore gives no file name.
String unnamedItem(AppLocalizations l10n, CategoryKind kind) => switch (kind) {
  CategoryKind.image => l10n.trashItemPhoto,
  CategoryKind.video => l10n.trashItemVideo,
  CategoryKind.audio => l10n.categoryItemAudio,
};

/// The thumbnail of a photo, cropped to fill. With [iconOnError] a failed
/// thumbnail draws an icon; otherwise it stays blank.
class MediaImage extends StatefulWidget {
  const MediaImage(
    this.mediaId, {
    super.key,
    this.iconOnError = false,
    this.size = MediaRepository.thumbnailSize,
    this.fit = BoxFit.cover,
    this.video = false,
  });

  final int mediaId;
  final bool video;
  final bool iconOnError;
  final int size;
  final BoxFit fit;

  @override
  State<MediaImage> createState() => _MediaImageState();
}

class _MediaImageState extends State<MediaImage> {
  late Future<Uint8List?> _bytes;

  @override
  void initState() {
    super.initState();
    _bytes = _load();
  }

  Future<Uint8List?> _load() => context.read<MediaRepository>().thumbnail(
    widget.mediaId,
    size: widget.size,
    video: widget.video,
  );

  @override
  void didUpdateWidget(MediaImage old) {
    super.didUpdateWidget(old);
    if (old.mediaId != widget.mediaId || old.size != widget.size) {
      _bytes = _load();
    }
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<Uint8List?>(
    future: _bytes,
    builder: (context, snapshot) {
      final bytes = snapshot.data;
      if (bytes == null) {
        if (!widget.iconOnError ||
            snapshot.connectionState != ConnectionState.done) {
          return const SizedBox();
        }
        return Center(
          child: Icon(
            Icons.broken_image,
            size: 48,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        );
      }
      return Image.memory(
        bytes,
        fit: widget.fit,
        gaplessPlayback: true,
        excludeFromSemantics: true,
      );
    },
  );
}
