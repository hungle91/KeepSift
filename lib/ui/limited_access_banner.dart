import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/media_permission_view_model.dart';
import 'status_banner.dart';

/// G5. Shows only while the user has allowed some photos; the button asks again.
class LimitedAccessBanner extends StatelessWidget {
  const LimitedAccessBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final access = context.watch<MediaPermissionViewModel>();
    if (access.state != MediaPermission.limited) return const SizedBox();
    final l10n = AppLocalizations.of(context);
    return StatusBanner(
      message: l10n.limitedAccessBanner,
      actionLabel: l10n.limitedAccessAllowAll,
      onAction: access.grant,
    );
  }
}
