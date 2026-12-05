import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';

/// SYSTEM_DESIGN §16.4.
String formatSize(AppLocalizations l10n, int bytes) {
  final units = [
    l10n.sizeBytes,
    l10n.sizeKilobytes,
    l10n.sizeMegabytes,
    l10n.sizeGigabytes,
  ];
  var unit = 0;
  var value = bytes.toDouble();
  while (unit < units.length - 1 && _roundTenths(value) >= 1000) {
    value /= 1000;
    unit++;
  }
  final number = NumberFormat.decimalPattern(l10n.localeName)
    ..maximumFractionDigits = 1;
  return units[unit](number.format(_roundTenths(value)));
}

double _roundTenths(double value) => (value * 10).round() / 10;
