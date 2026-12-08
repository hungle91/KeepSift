import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/consent_client.dart';
import '../l10n/app_localizations.dart';
import '../logic/ads_service.dart';
import '../logic/entitlement_view_model.dart';
import '../logic/results_view_model.dart';
import '../logic/scan_view_model.dart';
import 'theme.dart';

/// Banner slot (DESIGN_SYSTEM C11) in the S04 list. It keeps its height from
/// the first frame so the list does not jump when the ad arrives, and
/// collapses when Pro, while a scan runs, or when the ad cannot load.
class AdSlot extends StatefulWidget {
  const AdSlot({super.key});

  /// The height the banner reserves (SCREENS S04).
  static const height = 64.0;

  @override
  State<AdSlot> createState() => _AdSlotState();
}

class _AdSlotState extends State<AdSlot> {
  BannerHandle? _banner;
  var _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ads = context.watch<AdsService?>();
    final eligible =
        ads != null &&
        ads.adsReady &&
        !(context.watch<EntitlementViewModel?>()?.isPro ?? false) &&
        !context.watch<ScanViewModel>().running &&
        !context.watch<ResultsViewModel>().cleaning;
    if (!eligible) {
      _release();
    } else if (_banner == null && !_failed) {
      _banner = ads.loadBanner(
        onLoaded: _loaded,
        onFailed: () {
          if (mounted) setState(() => _failed = true);
        },
      );
    }
  }

  void _loaded() {
    if (mounted) setState(() {});
  }

  void _release() {
    _banner?.dispose();
    _banner = null;
  }

  @override
  void dispose() {
    _release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final banner = _banner;
    if (banner == null || _failed) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Space.s16),
      child: CustomPaint(
        foregroundPainter: _DashedBorder(theme.colorScheme.outline),
        child: SizedBox(
          height: AdSlot.height,
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                AppLocalizations.of(context).adLabel,
                style: theme.textTheme.labelMedium!.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              banner.widget,
            ],
          ),
        ),
      ),
    );
  }
}

/// The mockup's dashed 12 px rounded border (`.ad` in styles.css).
class _DashedBorder extends CustomPainter {
  const _DashedBorder(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(Radii.md),
        ),
      );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 8) {
        canvas.drawPath(metric.extractPath(d, d + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder old) => old.color != color;
}
