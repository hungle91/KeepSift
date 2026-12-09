import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/entitlement_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/entitlement_view_model.dart';
import 'status_banner.dart';
import 'theme.dart';

/// S16 (SCREENS S16), a full-screen dialog. Pops true when Pro is on.
class ProScreen extends StatefulWidget {
  const ProScreen({super.key});

  static Route<bool> page() => MaterialPageRoute<bool>(
    settings: const RouteSettings(name: 'pro'),
    fullscreenDialog: true,
    builder: (_) => const ProScreen(),
  );

  @override
  State<ProScreen> createState() => _ProScreenState();
}

enum _RestoreNotice { notFound, failed }

class _ProScreenState extends State<ProScreen> {
  _RestoreNotice? _notice;
  var _restoring = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<EntitlementViewModel>().loadPrice();
    });
  }

  Future<void> _restore() async {
    final model = context.read<EntitlementViewModel>();
    setState(() {
      _notice = null;
      _restoring = true;
    });
    final result = await model.restorePurchase();
    if (!mounted) return;
    setState(() {
      _restoring = false;
      _notice = switch (result) {
        RestoreResult.restored => null,
        RestoreResult.notFound => _RestoreNotice.notFound,
        RestoreResult.failed => _RestoreNotice.failed,
      };
    });
  }

  void _buy() {
    setState(() => _notice = null);
    context.read<EntitlementViewModel>().buy();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<EntitlementViewModel>();
    final theme = Theme.of(context);
    void leave() => Navigator.of(context).pop(model.isPro);

    if (model.isPro) {
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    Space.s16,
                    48,
                    Space.s16,
                    Space.s24,
                  ),
                  child: Semantics(
                    liveRegion: true,
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle,
                          size: 64,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.proSuccessTitle,
                          style: theme.textTheme.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.proSuccessBody,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _Actions(
                children: [_BigButton(l10n.proContinue, onPressed: leave)],
              ),
            ],
          ),
        ),
      );
    }

    final pending = model.status == ProStatus.pending;
    final priceFailed =
        model.priceState == PriceState.unavailable ||
        model.priceState == PriceState.failed;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          tooltip: l10n.proClose,
          onPressed: leave,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Space.s16,
                  Space.s8,
                  Space.s16,
                  Space.s24,
                ),
                child: _Comparison(l10n: l10n),
              ),
            ),
            _Actions(
              children: [
                if (pending)
                  _Notice(l10n.proPending)
                else if (priceFailed)
                  StatusBanner(
                    message: l10n.proPriceError,
                    actionLabel: l10n.retryButton,
                    onAction: model.loadPrice,
                  ),
                if (_notice == _RestoreNotice.notFound)
                  _Notice(l10n.proNotFound)
                else if (_notice == _RestoreNotice.failed)
                  StatusBanner(
                    message: l10n.proRestoreFailed,
                    actionLabel: l10n.retryButton,
                    onAction: _restore,
                  ),
                if (model.buyFailed && !pending && !priceFailed)
                  StatusBanner(
                    message: l10n.proBuyFailed,
                    actionLabel: l10n.retryButton,
                    onAction: _buy,
                  ),
                TextButton(
                  onPressed: _restoring ? null : _restore,
                  child: Text(l10n.proRestoreButton),
                ),
                if (!pending && !priceFailed)
                  _BigButton(
                    model.priceState == PriceState.ready
                        ? l10n.proBuyButton(model.price ?? '')
                        : l10n.proPriceLoading,
                    onPressed: model.priceState == PriceState.ready
                        ? _buy
                        : null,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Comparison extends StatelessWidget {
  const _Comparison({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final header = theme.textTheme.titleSmall;
    Widget cell(Widget child, {bool center = true}) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.s8, vertical: 12),
      child: Align(
        alignment: center ? Alignment.center : AlignmentDirectional.centerStart,
        child: child,
      ),
    );
    Widget check() => Icon(Icons.check, semanticLabel: l10n.proIncluded);
    TableRow row(String feature, Widget free, Widget pro) => TableRow(
      children: [cell(Text(feature), center: false), cell(free), cell(pro)],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(l10n.proTitle, style: theme.textTheme.headlineMedium),
        ),
        const SizedBox(height: Space.s8),
        Text(
          l10n.proTagline,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: Space.s16),
        Table(
          columnWidths: const {
            0: FlexColumnWidth(),
            1: IntrinsicColumnWidth(),
            2: IntrinsicColumnWidth(),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: TableBorder(
            horizontalInside: BorderSide(color: scheme.outlineVariant),
            bottom: BorderSide(color: scheme.outlineVariant),
          ),
          children: [
            TableRow(
              children: [
                cell(Text(l10n.proColFeature, style: header), center: false),
                cell(Text(l10n.proColFree, style: header)),
                cell(Text(l10n.proColPro, style: header)),
              ],
            ),
            row(l10n.proFeatureAnalysis, check(), check()),
            row(l10n.proFeatureDuplicates, check(), check()),
            row(
              l10n.proFeatureSimilar,
              Text('–', semanticsLabel: l10n.proNotIncluded),
              check(),
            ),
            row(
              l10n.proFeatureCompress,
              Text('–', semanticsLabel: l10n.proNotIncluded),
              check(),
            ),
            row(
              l10n.proFeatureAds,
              Text(l10n.proAdsFree),
              Text(l10n.proAdsPro),
            ),
          ],
        ),
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(
      Space.s16,
      Space.s8,
      Space.s16,
      Space.s16,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Space.s8,
      children: children,
    ),
  );
}

class _BigButton extends StatelessWidget {
  const _BigButton(this.label, {required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onPressed,
    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
    child: Text(label, textAlign: TextAlign.center),
  );
}

/// A notice with no action, as the pending and not-found states draw it.
class _Notice extends StatelessWidget {
  const _Notice(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      padding: const EdgeInsets.all(Space.s16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(Radii.md),
      ),
      child: Text(message),
    ),
  );
}
