import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/consent_client.dart';
import '../l10n/app_localizations.dart';
import '../logic/ads_service.dart';
import '../logic/entitlement_view_model.dart';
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
        !context.watch<ScanViewModel>().running;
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
    _failed = false;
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).adLabel,
            style: theme.textTheme.labelSmall!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.s4),
          Container(
            height: AdSlot.height,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Radii.md),
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: banner.widget,
          ),
        ],
      ),
    );
  }
}
