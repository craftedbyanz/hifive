import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late http.Request sent;
  HttpDictionaryDetails answering(int status, Object body) =>
      HttpDictionaryDetails(
        Uri.parse('https://api.test'),
        client: MockClient((request) async {
          sent = request;
          return http.Response(jsonEncode(body), status);
        }),
      );

  Future<Map<String, DictionaryDetailBody>> ask(HttpDictionaryDetails d) =>
      d.fetch(pair: 'en-vi', keys: ['run', 'look up'], idToken: 't1');

  test('asks for every key with the token and reads each body', () async {
    final got = await ask(
      answering(200, {
        'words': {
          'run': {
            'version': 3,
            'entries': [
              {'word': 'run', 'pos': 'VERB'},
            ],
          },
        },
      }),
    );
    expect(sent.url.path, '/v1/dictionary/en-vi');
    expect(sent.url.queryParametersAll['key'], ['run', 'look up']);
    expect(sent.headers['authorization'], 'Bearer t1');
    expect(got.keys, ['run']);
    expect(got['run']!.version, 3);
    expect(jsonDecode(got['run']!.json), [
      {'word': 'run', 'pos': 'VERB'},
    ]);
  });

  test('turns refusals and network failures into errors', () async {
    Future<DictionaryDetailError?> error(HttpDictionaryDetails d) async {
      try {
        await ask(d);
        return null;
      } on DictionaryDetailException catch (e) {
        return e.error;
      }
    }

    expect(await error(answering(401, {})), DictionaryDetailError.unauthorized);
    expect(await error(answering(429, {})), DictionaryDetailError.dailyLimit);
    expect(await error(answering(503, {})), DictionaryDetailError.unavailable);
    final offline = HttpDictionaryDetails(
      Uri.parse('https://api.test'),
      client: MockClient((_) async => throw const SocketException('offline')),
    );
    expect(await error(offline), DictionaryDetailError.unavailable);
  });

  test('reports missed words as JSON with the token', () async {
    await answering(200, {'kept': 2}).reportMisses(
      pair: 'en-vi',
      version: 3,
      queries: ['zorbing', 'blorpt'],
      idToken: 't1',
    );
    expect(sent.method, 'POST');
    expect(sent.url.path, '/v1/dictionary/en-vi/misses');
    expect(sent.headers['authorization'], 'Bearer t1');
    expect(jsonDecode(sent.body), {
      'version': 3,
      'queries': ['zorbing', 'blorpt'],
    });
    expect(
      () => answering(503, {}).reportMisses(
        pair: 'en-vi',
        version: 3,
        queries: ['zorbing'],
        idToken: 't1',
      ),
      throwsA(isA<DictionaryDetailException>()),
    );
  });
}
