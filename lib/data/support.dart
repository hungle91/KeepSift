import 'core_api.g.dart';

const supportEmail = 'support@xocami.com';

/// `versionName (versionCode)` of the installed app.
Future<String> appVersion() => CoreHostApi().appVersion();
