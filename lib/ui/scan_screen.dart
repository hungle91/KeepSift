import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../data/permission_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/scan_stage_name.dart';
import '../logic/scan_view_model.dart';
import 'results_screen.dart';
import 'similar_screen.dart';
import 'state_view.dart';
import 'theme.dart';

/// S03. Back only leaves; the scan belongs to [ScanViewModel] and goes on.
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  static const _route = 'scan';

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: _route),
    builder: (_) => const ScanScreen(),
  );

  static bool isPage(Route<dynamic> route) => route.settings.name == _route;

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  late final ScanViewModel _model;
  late final MediaPermissionViewModel _access;
  late final PermissionRepository _permissions;
  late bool _wasRunning;
  late final ScanResult? _resultAtOpen;
  var _cancelling = false;
  NotificationPermission? _notification;

  @override
  void initState() {
    super.initState();
    _model = context.read<ScanViewModel>();
    _access = context.read<MediaPermissionViewModel>()..addListener(_onAccess);
    _permissions = context.read<PermissionRepository>();
    _wasRunning = _model.running;
    _resultAtOpen = _model.result;
    _model.addListener(_onModel);
    _readNotification();
  }

  @override
  void dispose() {
    _model.removeListener(_onModel);
    _access.removeListener(_onAccess);
    super.dispose();
  }

  Future<void> _readNotification() async {
    try {
      final state = await _permissions.notification();
      if (mounted) setState(() => _notification = state);
    } catch (_) {
      // Unknown: the note promises no notification and the button stays hidden.
    }
  }

  // Access back, from the dialog or from settings: carry on with the scan the user asked for.
  void _onAccess() {
    final state = _access.state;
    if (_model.failure == ScanFailure.noAccess &&
        (state == MediaPermission.granted ||
            state == MediaPermission.limited)) {
      _retry();
    }
  }

  void _onModel() {
    final ended = _wasRunning && !_model.running;
    _wasRunning = _model.running;
    if (!ended || _model.failure != null || !mounted) return;
    final navigator = Navigator.of(context);
    // A cancel goes back to S02; a result takes S03's place, so Back from S04 reaches S02.
    if (_cancelling || identical(_model.result, _resultAtOpen)) {
      navigator.pop();
    } else if (_model.mode == ScanMode.fullLibrary) {
      navigator.pushReplacement(SimilarScreen.page());
    } else {
      navigator.pushReplacement(ResultsScreen.page());
    }
  }

  Future<void> _cancel() async {
    setState(() => _cancelling = true);
    try {
      await _model.cancel();
    } catch (_) {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  Future<void> _retry() async {
    setState(() => _cancelling = false);
    await _model.start(_model.mode);
  }

  Future<void> _askNotification() async {
    final state = await _permissions.requestNotification();
    if (mounted) setState(() => _notification = state);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = context.select<ScanViewModel, ScanFailure?>(
      (m) => m.failure,
    );
    if (failure != null) {
      final noAccess = failure == ScanFailure.noAccess;
      return Scaffold(
        appBar: AppBar(title: Text(l10n.scanTitle)),
        body: StateView(
          icon: Icons.warning,
          title: l10n.scanErrorTitle,
          body: noAccess ? l10n.scanNoAccessBody : l10n.scanFailedBody,
          actionLabel: noAccess ? l10n.scanGrantAccessButton : l10n.retryButton,
          onAction: noAccess ? _access.grant : _retry,
        ),
      );
    }
    final progress = context.select<ScanViewModel, ScanProgress?>(
      (m) => m.progress,
    );
    final canNotify =
        _notification == NotificationPermission.granted ||
        _notification == NotificationPermission.notRequired;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.scanTitle)),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.fromSTEB(
                Space.s16,
                Space.s8,
                Space.s16,
                Space.s16,
              ),
              child: progress == null || progress.total <= 0
                  ? _Preparing(l10n.scanPreparing)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: Space.s16,
                      children: [
                        _Progress(progress),
                        _Stages(progress.mode, progress.stage),
                        Text(
                          canNotify
                              ? l10n.scanBackgroundNotify
                              : l10n.scanBackground,
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        if (_notification == NotificationPermission.denied)
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: TextButton(
                              onPressed: _askNotification,
                              child: Text(l10n.scanNotifyButton),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                Space.s16,
                Space.s8,
                Space.s16,
                Space.s16,
              ),
              child: OutlinedButton(
                onPressed: _cancelling ? null : _cancel,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  textStyle: Theme.of(context).textTheme.titleMedium,
                ),
                child: Text(l10n.scanCancelButton),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Total not known yet: a title and an indeterminate bar.
class _Preparing extends StatelessWidget {
  const _Preparing(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: Space.s16,
    children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      ScanBar(label: title),
    ],
  );
}

class _Progress extends StatelessWidget {
  const _Progress(this.progress);

  final ScanProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Space.s16,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.scanProgress(progress.done, progress.total),
            style: Theme.of(context).textTheme.displaySmall!
                .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
        ScanBar(
          label: l10n.scanProgressLabel,
          value: (progress.done / progress.total).clamp(0, 1),
        ),
      ],
    );
  }
}

class ScanBar extends StatelessWidget {
  const ScanBar({super.key, required this.label, this.value});

  final String label;

  /// Null draws the indeterminate bar.
  final double? value;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    minHeight: 4,
    borderRadius: BorderRadius.circular(Radii.full),
    backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
    semanticsLabel: label,
    semanticsValue: value == null ? null : '${(value! * 100).round()}%',
  );
}

/// The stages S03 lists for a mode, in the order they run (SYSTEM_DESIGN §4).
List<ScanStage> scanStagesOf(ScanMode mode) => switch (mode) {
  ScanMode.standard => const [
    ScanStage.indexing,
    ScanStage.quickHash,
    ScanStage.fullHash,
    ScanStage.burst,
  ],
  ScanMode.fullLibrary => const [
    ScanStage.indexing,
    ScanStage.quickHash,
    ScanStage.fullHash,
    ScanStage.analyze,
    ScanStage.compare,
  ],
};

class _Stages extends StatelessWidget {
  const _Stages(this.mode, this.current);

  final ScanMode mode;
  final ScanStage current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final stages = scanStagesOf(mode);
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.s8,
          children: [
            for (final stage in stages)
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: Row(
                  spacing: 12,
                  children: [
                    SizedBox.square(
                      dimension: 24,
                      child: stages.indexOf(stage) < stages.indexOf(current)
                          ? Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                            )
                          : null,
                    ),
                    Expanded(
                      child: Text(
                        scanStageName(l10n, stage),
                        style: theme.textTheme.bodyLarge!.copyWith(
                          fontWeight: stage == current
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
