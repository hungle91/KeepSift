import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';
import '../logic/compress_run_view_model.dart';
import '../logic/format_size.dart';
import '../logic/media_permission_view_model.dart';
import 'cleanup_screen.dart';
import 'result_summary.dart';
import 'scan_screen.dart';
import 'state_view.dart';
import 'theme.dart';

/// S13 (SCREENS S13). Back only leaves: the run and its result belong to
/// [CompressRunViewModel].
class CompressRunScreen extends StatefulWidget {
  const CompressRunScreen({super.key});

  static const _route = 'compress-run';

  static Route<void> page() => MaterialPageRoute(
    settings: const RouteSettings(name: _route),
    builder: (_) => const CompressRunScreen(),
  );

  static bool isPage(Route<dynamic> route) => route.settings.name == _route;

  /// Whether S12 should open with S13 on top of it.
  static bool shows(CompressRunViewModel run) =>
      run.running || (run.result?.pairs.isNotEmpty ?? false);

  @override
  State<CompressRunScreen> createState() => _CompressRunScreenState();
}

class _CompressRunScreenState extends State<CompressRunScreen> {
  late final CompressRunViewModel _model;
  late final MediaPermissionViewModel _access;
  var _trashing = false;

  /// The user chose; the pop is theirs, not [_onModel]'s.
  var _leaving = false;

  @override
  void initState() {
    super.initState();
    _model = context.read<CompressRunViewModel>()..addListener(_onModel);
    _access = context.read<MediaPermissionViewModel>()..addListener(_onAccess);
    // Opened after the run ended with nothing to show.
    WidgetsBinding.instance.addPostFrameCallback((_) => _onModel());
  }

  @override
  void dispose() {
    _model.removeListener(_onModel);
    _access.removeListener(_onAccess);
    super.dispose();
  }

  // A cancel that made no copy goes back to S12 without a word.
  void _onModel() {
    if (_leaving || _model.running || _model.result != null || !mounted) {
      return;
    }
    final route = ModalRoute.of(context);
    if (route?.isCurrent ?? false) Navigator.of(context).pop();
  }

  // Access back, from the dialog or from settings: run again what the user asked for.
  void _onAccess() {
    final result = _model.result;
    final state = _access.state;
    if (result != null &&
        result.pairs.isEmpty &&
        result.stop == CompressStop.noAccess &&
        _model.canRetry &&
        (state == MediaPermission.granted ||
            state == MediaPermission.limited)) {
      unawaited(_retry());
    }
  }

  Future<void> _retry() async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    switch (await _model.retry()) {
      case StartResult.started:
        return;
      case StartResult.busy:
        messenger.showSnackBar(SnackBar(content: Text(l10n.compressBusy)));
      case StartResult.failed:
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.compressStartFailed)),
        );
    }
  }

  // The state may already be back without a change to hear, so check after the ask too.
  Future<void> _grant() async {
    await _access.grant();
    if (mounted) _onAccess();
  }

  void _keep() {
    _leaving = true;
    _model.dismiss();
    Navigator.of(context).pop();
  }

  void _home() {
    _leaving = true;
    _model.dismiss();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Future<void> _trash() async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    final pairs = _model.result?.pairs ?? const [];
    setState(() => _trashing = true);
    try {
      final List<int> ids;
      try {
        ids = await _model.originalsToTrash();
      } catch (_) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.cleanupTrashFailed)),
        );
        return;
      }
      if (!mounted) return;
      if (ids.isEmpty) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.compressCopiesGone)),
        );
        return;
      }
      final picked = ids.toSet();
      final bytes = pairs
          .where((p) => picked.contains(p.originalId))
          .fold(0, (sum, p) => sum + p.originalSize);
      // The choice is made once the system dialog is agreed to.
      if (await runCompressCleanup(context, ids: ids, bytes: bytes)) {
        _model.dismiss();
      }
    } finally {
      if (mounted) setState(() => _trashing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final model = context.watch<CompressRunViewModel>();
    final result = model.result;
    if (model.running) return _Running(model);
    if (result == null) return const Scaffold();
    if (result.pairs.isNotEmpty) {
      return _Result(
        result,
        originalBytes: model.originalBytes,
        copyBytes: model.copyBytes,
        busy: _trashing,
        onTrash: _trash,
        onKeep: _keep,
      );
    }
    final noAccess = result.stop == CompressStop.noAccess;
    final completed = result.stop == CompressStop.completed;
    final allSmall = completed && result.unreadable == 0 && result.noGain > 0;
    final (icon, title, body, action, onAction) = switch (result.stop) {
      CompressStop.noSpace => (
        Icons.warning,
        l10n.compressNoSpaceTitle,
        l10n.compressNoSpaceBody,
        l10n.resultsHomeButton,
        _home,
      ),
      _ when allSmall => (
        Icons.check_circle,
        l10n.compressAllSmallTitle,
        l10n.compressAllSmallBody,
        l10n.resultsHomeButton,
        _home,
      ),
      // Reading the same photos again would fail the same way.
      _ when completed && result.unreadable > 0 => (
        Icons.warning,
        l10n.compressFailedTitle,
        [
          l10n.compressResultUnreadable(result.unreadable),
          if (result.noGain > 0) l10n.compressResultNoGain(result.noGain),
          l10n.compressFailedBody,
        ].join('\n'),
        l10n.resultsHomeButton,
        _home,
      ),
      _ when noAccess => (
        Icons.warning,
        l10n.compressFailedTitle,
        l10n.compressNoAccessBody,
        l10n.scanGrantAccessButton,
        _grant,
      ),
      _ when model.canRetry => (
        Icons.warning,
        l10n.compressFailedTitle,
        l10n.compressFailedBody,
        l10n.retryButton,
        _retry,
      ),
      _ => (
        Icons.warning,
        l10n.compressFailedTitle,
        l10n.compressFailedBody,
        l10n.resultsHomeButton,
        _home,
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.compressTitle)),
      body: StateView(
        icon: icon,
        title: title,
        body: body,
        actionLabel: action,
        onAction: onAction,
        action: StateAction.outlined,
      ),
    );
  }
}

class _Running extends StatelessWidget {
  const _Running(this.model);

  final CompressRunViewModel model;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final progress = model.progress;
    final known = progress != null && progress.total > 0;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.compressRunTitle)),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Space.s16,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      known
                          ? l10n.compressProgress(progress.done, progress.total)
                          : l10n.compressPreparing,
                      style: known
                          ? theme.textTheme.displaySmall!.copyWith(
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            )
                          : theme.textTheme.titleMedium,
                    ),
                  ),
                  ScanBar(
                    label: l10n.compressProgressLabel,
                    value: known
                        ? (progress.done / progress.total).clamp(0, 1)
                        : null,
                  ),
                  Text(
                    l10n.compressKept,
                    style: theme.textTheme.bodyLarge!.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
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
                onPressed: model.cancelling ? null : model.cancel,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  textStyle: theme.textTheme.titleMedium,
                ),
                child: Text(l10n.compressCancelButton),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result(
    this.result, {
    required this.originalBytes,
    required this.copyBytes,
    required this.busy,
    required this.onTrash,
    required this.onKeep,
  });

  final CompressFinished result;
  final int originalBytes;
  final int copyBytes;
  final bool busy;
  final VoidCallback onTrash;
  final VoidCallback onKeep;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final made = result.pairs.length;
    final skipped = result.noGain + result.unreadable;
    final stop = result.stop;
    final warn =
        stop == CompressStop.noSpace ||
        stop == CompressStop.noAccess ||
        stop == CompressStop.failed ||
        (stop == CompressStop.completed && skipped > 0);
    final title = switch (stop) {
      CompressStop.completed when skipped == 0 => l10n.compressResultDone(made),
      CompressStop.completed => l10n.compressResultPartial(made, skipped),
      CompressStop.noSpace => l10n.compressResultNoSpace(made),
      _ => l10n.compressResultStopped(made),
    };
    final lines = [
      if (stop == CompressStop.completed && skipped == 0)
        l10n.compressResultSavedIn,
      if (stop == CompressStop.noAccess) l10n.compressResultNoAccess,
      if (stop == CompressStop.failed) l10n.compressResultFailed,
      if (stop != CompressStop.completed) l10n.compressResultKept(made),
      if (stop == CompressStop.noSpace) l10n.compressResultNoSpaceHint,
      if (result.unreadable > 0)
        l10n.compressResultUnreadable(result.unreadable),
      if (result.noGain > 0) l10n.compressResultNoGain(result.noGain),
    ];
    final muted = theme.textTheme.bodyMedium!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      Space.s16,
                      48,
                      Space.s16,
                      Space.s16,
                    ),
                    child: Column(
                      spacing: Space.s16,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: Space.s24,
                          ),
                          child: Column(
                            spacing: 12,
                            children: [
                              Icon(
                                warn
                                    ? Icons.warning
                                    : stop == CompressStop.cancelled
                                    ? Icons.info_outline
                                    : Icons.check_circle,
                                size: 64,
                                color: warn
                                    ? theme.colorScheme.error
                                    : theme.colorScheme.primary,
                              ),
                              Semantics(
                                header: true,
                                liveRegion: true,
                                child: Text(
                                  title,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                              for (final line in lines)
                                Text(
                                  line,
                                  textAlign: TextAlign.center,
                                  style: muted,
                                ),
                            ],
                          ),
                        ),
                        ResultSummary(
                          figures: [
                            (
                              bytes: originalBytes,
                              label: l10n.compressResultOriginals,
                            ),
                            (
                              bytes: copyBytes,
                              label: l10n.compressResultCopies,
                            ),
                          ],
                        ),
                        Text(
                          l10n.compressResultExtra(formatSize(l10n, copyBytes)),
                          textAlign: TextAlign.center,
                          style: muted,
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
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
                      OutlinedButton(
                        onPressed: busy ? null : onTrash,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        child: Text(
                          l10n.compressTrashOriginalsButton,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      FilledButton(
                        onPressed: busy ? null : onKeep,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          textStyle: theme.textTheme.titleMedium,
                        ),
                        child: Text(
                          l10n.compressKeepOriginalsButton,
                          textAlign: TextAlign.center,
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
    );
  }
}
