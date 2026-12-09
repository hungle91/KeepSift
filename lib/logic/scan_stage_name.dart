import '../data/core_api.g.dart';
import '../l10n/app_localizations.dart';

String scanStageName(AppLocalizations l10n, ScanStage stage) => switch (stage) {
  ScanStage.indexing => l10n.scanStageIndexing,
  ScanStage.quickHash => l10n.scanStageQuickHash,
  ScanStage.fullHash => l10n.scanStageFullHash,
  ScanStage.burst => l10n.scanStageBurst,
  ScanStage.analyze => l10n.scanStageAnalyze,
  ScanStage.compare => l10n.scanStageCompare,
};
