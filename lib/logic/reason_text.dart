import '../l10n/app_localizations.dart';
import 'format_size.dart';

enum ReasonGroup { exact, burst, similar }

/// The reason line for a group (SYSTEM_DESIGN §5.3) from the native reason code and its params.
String reasonText(
  AppLocalizations l10n,
  ReasonGroup group,
  String code,
  Map<String, String> params,
) {
  final count = int.parse(params['count']!);
  final groupSentence = switch (group) {
    ReasonGroup.exact => l10n.reasonGroupExact,
    ReasonGroup.burst => l10n.reasonGroupBurst(
      count,
      _duration(l10n, int.parse(params['seconds']!)),
    ),
    ReasonGroup.similar => l10n.reasonGroupSimilar(count),
  };
  String size() => formatSize(l10n, int.parse(params['size']!));
  final keeper = switch (code) {
    'favorite' => l10n.reasonKeepFavorite,
    'original' => l10n.reasonKeepOriginal(params['bucket']!),
    'highest_resolution' => l10n.reasonKeepHighestResolution,
    'sharpest' => l10n.reasonKeepSharpest(size()),
    'largest' => l10n.reasonKeepLargest(size()),
    'earliest' => l10n.reasonKeepEarliest,
    _ => null,
  };
  return keeper == null
      ? groupSentence
      : l10n.reasonLine(groupSentence, keeper);
}

String _duration(AppLocalizations l10n, int seconds) {
  if (seconds < 60) return l10n.durationSeconds(seconds);
  if (seconds < 3600) return l10n.durationMinutes((seconds / 60).ceil());
  return l10n.durationHours((seconds / 3600).ceil());
}
