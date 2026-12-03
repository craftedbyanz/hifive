import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/models/models.dart';
import '../../domain/repositories/sentence_translator.dart';

/// [SentenceTranslator] through the Worker's `/v1/translate`, which asks
/// its AI layer (`worker/src/translate.ts`).
class HttpSentenceTranslator implements SentenceTranslator {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpSentenceTranslator(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 30),
  }) : _client = client ?? http.Client();

  @override
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  }) async {
    if (idToken == null) {
      throw const TranslateException(TranslateError.unauthorized);
    }
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/translate'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({'language': language.code, 'text': text}),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const TranslateException(TranslateError.unavailable);
    } on SocketException {
      throw const TranslateException(TranslateError.unavailable);
    } on http.ClientException {
      throw const TranslateException(TranslateError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        try {
          final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
          final out = (body['text'] as String).trim();
          if (out.isEmpty) throw const FormatException();
          return out;
        } on Object {
          throw const TranslateException(TranslateError.unavailable);
        }
      case 401:
        throw const TranslateException(TranslateError.unauthorized);
      case 429:
        throw const TranslateException(TranslateError.dailyLimit);
      default:
        throw const TranslateException(TranslateError.unavailable);
    }
  }
}
