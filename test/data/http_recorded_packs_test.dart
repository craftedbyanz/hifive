import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictation/recorded.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const lesson = RecordedLesson(
    id: 847,
    title: 'Cam7',
    section: 'Cam 7',
    ms: 1000,
    sentences: 1,
    audio: 'dictation/en/847.0123456789ab.m4a',
    bytes: 4,
    sha256: 'x',
  );

  test('reads the manifest\'s dictation pack for a language', () async {
    final packs = HttpRecordedPacks(
      Uri.parse('https://api.test'),
      client: MockClient(
        (request) async => http.Response(
          jsonEncode({
            'dictation': {
              'en': {
                'version': 2,
                'path': 'dictation/en/2.sqlite.gz',
                'bytes': 10,
                'sha256': 'ab',
              },
            },
          }),
          200,
        ),
      ),
    );
    final en = await packs.latest('en');
    expect(
      (en!.pair, en.version, en.path),
      ('en', 2, 'dictation/en/2.sqlite.gz'),
    );
    expect(await packs.latest('ko'), isNull);
  });

  test('fetches a lesson\'s audio signed in, telling the progress', () async {
    late http.BaseRequest sent;
    final packs = HttpRecordedPacks(
      Uri.parse('https://api.test'),
      client: MockClient.streaming((request, _) async {
        sent = request;
        return http.StreamedResponse(
          Stream.fromIterable([
            [1, 2],
            [3, 4],
          ]),
          200,
          contentLength: 4,
        );
      }),
    );
    final seen = <double>[];
    final bytes = await packs.audio(lesson, idToken: 't1', progress: seen.add);
    expect(sent.url.path, '/v1/media/dictation/en/847.0123456789ab.m4a');
    expect(sent.headers['authorization'], 'Bearer t1');
    expect(bytes, [1, 2, 3, 4]);
    expect(seen, [.5, 1]);
  });

  test('throws when the server refuses the audio', () async {
    final packs = HttpRecordedPacks(
      Uri.parse('https://api.test'),
      client: MockClient((_) async => http.Response('', 401)),
    );
    await expectLater(
      packs.audio(lesson, idToken: 'bad'),
      throwsA(isA<http.ClientException>()),
    );
  });
}
