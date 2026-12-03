import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late http.Request sent;
  HttpSentenceTranslator answering(int status, Object body) =>
      HttpSentenceTranslator(
        Uri.parse('https://api.test'),
        client: MockClient((request) async {
          sent = request;
          return http.Response.bytes(utf8.encode(jsonEncode(body)), status);
        }),
      );

  Future<Object> ask(HttpSentenceTranslator t, {String? token = 't1'}) => t
      .translate(idToken: token, language: Language.english, text: 'Hi.')
      .then<Object>((v) => v, onError: (Object e) => e);

  test('sends the sentence with the token and reads the translation', () async {
    final got = await ask(answering(200, {'text': ' Xin chào. ', 'left': 29}));
    expect(got, 'Xin chào.');
    expect(sent.url.path, '/v1/translate');
    expect(sent.headers['authorization'], 'Bearer t1');
    expect(jsonDecode(sent.body), {'language': 'en', 'text': 'Hi.'});
  });

  test('names each refusal', () async {
    TranslateError? errorOf(Object o) =>
        o is TranslateException ? o.error : null;
    expect(
      errorOf(await ask(answering(200, {}), token: null))!,
      TranslateError.unauthorized,
    );
    expect(errorOf(await ask(answering(401, {}))), TranslateError.unauthorized);
    expect(errorOf(await ask(answering(429, {}))), TranslateError.dailyLimit);
    expect(errorOf(await ask(answering(502, {}))), TranslateError.unavailable);
    expect(
      errorOf(await ask(answering(200, {'text': ''}))),
      TranslateError.unavailable,
    );
  });
}
