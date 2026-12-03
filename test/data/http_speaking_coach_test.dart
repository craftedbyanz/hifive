import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/speaking/speaking.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late http.Request sent;
  HttpSpeakingCoach answering(int status, Object body) => HttpSpeakingCoach(
    Uri.parse('https://api.test'),
    client: MockClient((request) async {
      sent = request;
      return http.Response.bytes(utf8.encode(jsonEncode(body)), status);
    }),
  );
  const round = RoundStats(
    round: 1,
    length: Duration(minutes: 4),
    transcript: 'my hometown is small',
    words: 4,
    wordsPerMinute: 80,
    pauses: 1,
    fillers: 0,
  );

  Future<Object> ask(HttpSpeakingCoach c, {String? token = 't1'}) => c
      .feedback(
        idToken: token,
        language: Language.english,
        level: 'A2',
        topic: 'Your hometown',
        rounds: const [round],
      )
      .then<Object>((v) => v, onError: (Object e) => e);

  test(
    'sends only the transcripts with the token and reads the feedback',
    () async {
      final got = await ask(
        answering(200, {
          'left': 2,
          'feedback': {
            'fluency': 70,
            'vocabulary': 80,
            'grammar': 60,
            'progress': 'Tốt hơn.',
            'tips': <Object>[],
            'summary': 'Cố lên!',
          },
        }),
      );
      expect(got, isA<SpeakingFeedback>());
      expect((got as SpeakingFeedback).grammar, 60);
      expect(sent.url.path, '/v1/speaking/feedback');
      expect(sent.headers['authorization'], 'Bearer t1');
      expect(jsonDecode(sent.body), {
        'language': 'en',
        'level': 'A2',
        'topic': 'Your hometown',
        'rounds': [
          {'seconds': 240, 'transcript': 'my hometown is small'},
        ],
      });
    },
  );

  test('turns refusals and failures into errors', () async {
    Future<SpeakingFeedbackError?> error(int status) async =>
        switch (await ask(answering(status, {'error': 'x'}))) {
          SpeakingFeedbackException(:final error) => error,
          _ => null,
        };
    expect(await error(429), SpeakingFeedbackError.dailyLimit);
    expect(await error(400), SpeakingFeedbackError.length);
    expect(await error(401), SpeakingFeedbackError.unauthorized);
    expect(await error(503), SpeakingFeedbackError.unavailable);
    final signedOut = await ask(answering(200, {}), token: null);
    expect(
      (signedOut as SpeakingFeedbackException).error,
      SpeakingFeedbackError.unauthorized,
    );
  });
}
