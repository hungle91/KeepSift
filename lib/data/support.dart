import 'core_api.g.dart';

/// Placeholder: replace with the real support address before release.
const supportEmail = 'support@keepsift.example';

/// `versionName (versionCode)` of the installed app.
Future<String> appVersion() => CoreHostApi().appVersion();
