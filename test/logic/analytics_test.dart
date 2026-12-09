import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/logic/analytics.dart';

import '../support/fake_analytics.dart';

void main() {
  test('counts go out as buckets', () {
    expect(
      [
        0,
        1,
        9,
        10,
        49,
        50,
        199,
        200,
        999,
        1000,
        50000,
      ].map(Analytics.countBucket),
      [
        '0',
        '1-9',
        '1-9',
        '10-49',
        '10-49',
        '50-199',
        '50-199',
        '200-999',
        '200-999',
        '1000+',
        '1000+',
      ],
    );
  });

  test('sizes go out as buckets', () {
    expect(
      [
        0,
        (10 << 20) - 1,
        10 << 20,
        1 << 30,
        10 << 30,
      ].map(Analytics.bytesBucket),
      ['<10MB', '<10MB', '10-100MB', '1-10GB', '10GB+'],
    );
  });

  test('durations go out as buckets', () {
    expect(
      [
        5,
        10,
        59,
        120,
        599,
        600,
      ].map((s) => Analytics.durationBucket(Duration(seconds: s))),
      ['<10s', '10-30s', '30-60s', '1-3m', '3-10m', '10m+'],
    );
  });

  test('the share a compression saved goes out in steps of 10%', () {
    expect(
      [
        (1000, 1000),
        (1000, 1200),
        (1000, 901),
        (1000, 900),
        (1000, 410),
        (1000, 0),
        (0, 0),
      ].map((p) => Analytics.savedRatioBucket(p.$1, p.$2)),
      ['0-10%', '0-10%', '0-10%', '10-20%', '50-60%', '90-100%', '0-10%'],
    );
  });

  test('each event carries only its documented parameters', () {
    final (client, analytics) = fakeAnalytics();
    analytics
      ..scanStarted('standard')
      ..scanCompleted('standard', 12345, const Duration(seconds: 42))
      ..groupsFound(7)
      ..selectionWhatIf(3 << 30)
      ..deleteConfirmed('trash', 120)
      ..trashRestore()
      ..paywallView('settings')
      ..purchaseSuccess()
      ..adImpression('banner')
      ..compressCompleted('balanced', 18, 96000000, 41000000);

    expect(client.names, [
      'scan_started',
      'scan_completed',
      'groups_found',
      'selection_whatif',
      'delete_confirmed',
      'trash_restore',
      'paywall_view',
      'purchase_success',
      'ad_impression',
      'compress_completed',
    ]);
    expect(client.params('scan_started'), {'mode': 'standard'});
    expect(client.params('scan_completed'), {
      'mode': 'standard',
      'count_bucket': '1000+',
      'duration_bucket': '30-60s',
    });
    expect(client.params('groups_found'), {'n_bucket': '1-9'});
    expect(client.params('selection_whatif'), {'bytes_bucket': '1-10GB'});
    expect(client.params('delete_confirmed'), {
      'action': 'trash',
      'count_bucket': '50-199',
    });
    expect(client.params('trash_restore'), isEmpty);
    expect(client.params('paywall_view'), {'source': 'settings'});
    expect(client.params('purchase_success'), isEmpty);
    expect(client.params('ad_impression'), {'type': 'banner'});
    expect(client.params('compress_completed'), {
      'level': 'balanced',
      'count_bucket': '10-49',
      'saved_ratio_bucket': '50-60%',
    });
  });

  test('the language is set once per change', () {
    final (client, analytics) = fakeAnalytics();
    analytics
      ..language('vi')
      ..language('vi')
      ..language('en');

    expect(client.languages, ['vi', 'en']);
  });
}
