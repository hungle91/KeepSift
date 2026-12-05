import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepsift/l10n/app_localizations.dart';
import 'package:keepsift/logic/reason_text.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));

  String? reason(ReasonGroup group, String code, Map<String, String> params) =>
      reasonText(en, group, code, params);

  test('builds the group sentence for each group type', () {
    expect(
      reason(ReasonGroup.exact, 'earliest', {'count': '2', 'size': '1'}),
      'Identical down to the byte. The kept photo is the oldest copy.',
    );
    expect(
      reason(ReasonGroup.burst, 'earliest', {
        'count': '3',
        'size': '1',
        'seconds': '2',
      }),
      '3 photos taken within 2 seconds. The kept photo is the oldest copy.',
    );
    expect(
      reason(ReasonGroup.similar, 'earliest', {'count': '4', 'size': '1'}),
      '4 similar photos. The kept photo is the oldest copy.',
    );
  });

  test('builds the keeper sentence for each reason code', () {
    String keeper(String code, [Map<String, String> extra = const {}]) =>
        reason(ReasonGroup.exact, code, {
          'count': '2',
          'size': '4100000',
          ...extra,
        })!.substring('Identical down to the byte. '.length);

    expect(keeper('favorite'), 'The kept photo is a favorite.');
    expect(
      keeper('original', {'bucket': 'Camera'}),
      'The kept photo is the original in Camera.',
    );
    expect(
      keeper('highest_resolution'),
      'The kept photo has the highest resolution.',
    );
    expect(keeper('sharpest'), 'The kept photo is the sharpest, 4.1 MB.');
    expect(keeper('largest'), 'The kept photo is the largest, 4.1 MB.');
    expect(keeper('earliest'), 'The kept photo is the oldest copy.');
  });

  test('an unknown code leaves only the group sentence', () {
    expect(
      reason(ReasonGroup.similar, 'brightest', {'count': '2', 'size': '1'}),
      '2 similar photos.',
    );
  });

  test('a burst span is shown in seconds, minutes or hours, rounded up', () {
    String span(int seconds) => reason(ReasonGroup.burst, 'unknown', {
      'count': '2',
      'size': '1',
      'seconds': '$seconds',
    })!.replaceAll(RegExp(r'^2 photos taken within |\.$'), '');

    expect(span(1), '1 second');
    expect(span(59), '59 seconds');
    expect(span(60), '1 minute');
    expect(span(61), '2 minutes');
    expect(span(3599), '60 minutes');
    expect(span(3600), '1 hour');
    expect(span(3601), '2 hours');
  });

  test('Japanese joins the two sentences without a space', () {
    final ja = lookupAppLocalizations(const Locale('ja'));
    expect(
      reasonText(ja, ReasonGroup.exact, 'favorite', {
        'count': '2',
        'size': '1',
      }),
      'バイト単位で同一です。残す写真はお気に入りです。',
    );
  });

  test(
    'ru, pl and ar use the right plural forms at the edge counts (§16.8)',
    () {
      List<String> burst(String locale) => [1, 2, 5, 11, 21, 100]
          .map(
            (n) =>
                lookupAppLocalizations(Locale(locale))
                    .reasonGroupBurstSeconds(n, n),
          )
          .toList();

      expect(burst('ru'), [
        '1 снимок сделан за 1 секунду.',
        '2 снимка сделаны за 2 секунды.',
        '5 снимков сделано за 5 секунд.',
        '11 снимков сделано за 11 секунд.',
        '21 снимок сделан за 21 секунду.',
        '100 снимков сделано за 100 секунд.',
      ]);
      expect(burst('pl'), [
        '1 zdjęcie zrobione w ciągu 1 sekundy.',
        '2 zdjęcia zrobione w ciągu 2 sekund.',
        '5 zdjęć zrobionych w ciągu 5 sekund.',
        '11 zdjęć zrobionych w ciągu 11 sekund.',
        '21 zdjęć zrobionych w ciągu 21 sekund.',
        '100 zdjęć zrobionych w ciągu 100 sekund.',
      ]);
      expect(burst('ar'), [
        'صورة واحدة التُقطت خلال ثانية واحدة.',
        'صورتان التُقطتا خلال ثانيتين.',
        '5 صور التُقطت خلال 5 ثوانٍ.',
        '11 صورة التُقطت خلال 11 ثانية.',
        '21 صورة التُقطت خلال 21 ثانية.',
        '100 صورة التُقطت خلال 100 ثانية.',
      ]);
    },
  );

  test('a missing or broken keeper param leaves only the group sentence', () {
    expect(
      reason(ReasonGroup.similar, 'original', {'count': '2', 'size': '1'}),
      '2 similar photos.',
    );
    expect(
      reason(ReasonGroup.similar, 'sharpest', {'count': '2', 'size': 'x'}),
      '2 similar photos.',
    );
  });

  test('no reason line when the group sentence cannot be built', () {
    expect(reason(ReasonGroup.similar, 'favorite', {'size': '1'}), isNull);
    expect(
      reason(ReasonGroup.burst, 'favorite', {'count': '2', 'size': '1'}),
      isNull,
    );
  });
}
