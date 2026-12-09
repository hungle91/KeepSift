import '../data/core_api.g.dart' show GroupType;
import '../l10n/app_localizations.dart';
import 'format_size.dart';

enum ReasonGroup {
  exact,
  burst,
  similar;

  static ReasonGroup of(GroupType type) => switch (type) {
    GroupType.exact => exact,
    GroupType.burst => burst,
    GroupType.similar => similar,
  };
}

/// The reason codes of SYSTEM_DESIGN §5.3; [code] is the string native sends.
enum ReasonCode {
  favorite('favorite'),
  original('original'),
  highestResolution('highest_resolution'),
  sharpest('sharpest'),
  largest('largest'),
  earliest('earliest');

  const ReasonCode(this.code);

  final String code;

  static ReasonCode? parse(String code) =>
      values.where((c) => c.code == code).firstOrNull;
}

/// The reason line for a group (SYSTEM_DESIGN §5.3) from the native reason code and its params.
/// Null when the group sentence cannot be built; the keeper sentence is dropped when its params
/// are missing or [withKeeper] is false (the user chose another keeper), so a code or param from a newer or broken scan never breaks the screen.
String? reasonText(
  AppLocalizations l10n,
  ReasonGroup group,
  String code,
  Map<String, String> params, {
  bool withKeeper = true,
}) {
  int? number(String key) => int.tryParse(params[key] ?? '');
  final count = number('count');
  final seconds = number('seconds');
  if (count == null || (group == ReasonGroup.burst && seconds == null)) {
    return null;
  }
  final groupSentence = switch (group) {
    ReasonGroup.exact => l10n.reasonGroupExact,
    ReasonGroup.burst => _burst(l10n, count, seconds!),
    ReasonGroup.similar => l10n.reasonGroupSimilar(count),
  };
  final size = number('size');
  final bucket = params['bucket'];
  final keeper = switch (ReasonCode.parse(code)) {
    ReasonCode.favorite => l10n.reasonKeepFavorite,
    ReasonCode.original when bucket != null => l10n.reasonKeepOriginal(bucket),
    ReasonCode.highestResolution => l10n.reasonKeepHighestResolution,
    ReasonCode.sharpest when size != null => l10n.reasonKeepSharpest(
      formatSize(l10n, size),
    ),
    ReasonCode.largest when size != null => l10n.reasonKeepLargest(
      formatSize(l10n, size),
    ),
    ReasonCode.earliest => l10n.reasonKeepEarliest,
    _ => null,
  };
  return keeper == null || !withKeeper
      ? groupSentence
      : l10n.reasonLine(groupSentence, keeper);
}

String _burst(AppLocalizations l10n, int count, int seconds) {
  if (seconds < 60) return l10n.reasonGroupBurstSeconds(count, seconds);
  if (seconds < 3600) {
    return l10n.reasonGroupBurstMinutes(count, (seconds / 60).ceil());
  }
  return l10n.reasonGroupBurstHours(count, (seconds / 3600).ceil());
}
