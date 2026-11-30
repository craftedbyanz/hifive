import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/journal/journal.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late http.Request sent;
  HttpJournalReviewer answering(int status, Object body) => HttpJournalReviewer(
    Uri.parse('https://api.test'),
    now: () => DateTime(2026, 11, 30),
    client: MockClient((request) async {
      sent = request;
      return http.Response.bytes(utf8.encode(jsonEncode(body)), status);
    }),
  );

  Future<Object> ask(HttpJournalReviewer r, {String? token = 't1'}) => r
      .review(
        idToken: token,
        language: Language.english,
        level: 'A2',
        text: 'Today I go to school.',
      )
      .then<Object>((v) => v, onError: (Object e) => e);

  test('sends the entry with the token and reads the review', () async {
    final got = await ask(
      answering(200, {
        'left': 2,
        'review': {
          'grammar': 70,
          'spelling': 90,
          'naturalness': 80,
          'issues': [
            {
              'kind': 'grammar',
              'original': 'I go',
              'fix': 'I went',
              'note': 'x',
            },
          ],
          'rewrite': 'Today I went to school.',
          'summary': 'Tốt.',
        },
      }),
    );
    expect(sent.url.path, '/v1/journal/review');
    expect(sent.headers['authorization'], 'Bearer t1');
    expect(jsonDecode(sent.body), {
      'language': 'en',
      'level': 'A2',
      'text': 'Today I go to school.',
    });
    final review = got as JournalReview;
    expect(review.overall, 80);
    expect(review.issues.single.fix, 'I went');
    expect(review.at, DateTime(2026, 11, 30));
  });

  test('turns refusals and failures into errors', () async {
    Future<JournalReviewError> error(
      int status, [
      Object body = const {},
    ]) async =>
        (await ask(answering(status, body)) as JournalReviewException).error;
    expect(await error(429), JournalReviewError.dailyLimit);
    expect(await error(401), JournalReviewError.unauthorized);
    expect(await error(400), JournalReviewError.length);
    expect(await error(502), JournalReviewError.unavailable);
    expect(
      await error(200, {'review': 'nope'}),
      JournalReviewError.unavailable,
    );
    final signedOut = await ask(answering(200, {}), token: null);
    expect(
      (signedOut as JournalReviewException).error,
      JournalReviewError.unauthorized,
    );
  });
}
