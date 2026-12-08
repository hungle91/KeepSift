import 'package:keepsift/data/analytics_client.dart';
import 'package:keepsift/logic/analytics.dart';

class FakeAnalyticsClient implements AnalyticsClient {
  final events = <(String, Map<String, String>)>[];
  final languages = <String>[];

  @override
  Future<void> log(String name, Map<String, String> params) async =>
      events.add((name, params));

  @override
  Future<void> setLanguage(String tag) async => languages.add(tag);

  List<String> get names => [for (final (name, _) in events) name];

  Map<String, String> params(String name) =>
      events.firstWhere((e) => e.$1 == name).$2;
}

(FakeAnalyticsClient, Analytics) fakeAnalytics() {
  final client = FakeAnalyticsClient();
  return (client, Analytics(client));
}
