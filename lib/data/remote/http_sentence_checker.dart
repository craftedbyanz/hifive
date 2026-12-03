import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/combining/combining.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/sentence_checker.dart';

/// [SentenceChecker] through the Worker's `/v1/combining/check`, which asks
/// its AI layer (`worker/src/combining.ts`).
class HttpSentenceChecker implements SentenceChecker {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpSentenceChecker(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 30),
  }) : _client = client ?? http.Client();

  @override
  Future<CombineCheck> check({
    required String? idToken,
    required Language language,
    required String level,
    required CombineSet set,
    required String answer,
  }) async {
    if (idToken == null) {
      throw const CombineCheckException(CombineCheckError.unauthorized);
    }
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/combining/check'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'language': language.code,
              'level': level,
              'pattern': set.pattern.words,
              'parts': set.parts,
              'models': set.answers,
              'answer': answer,
            }),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const CombineCheckException(CombineCheckError.unavailable);
    } on SocketException {
      throw const CombineCheckException(CombineCheckError.unavailable);
    } on http.ClientException {
      throw const CombineCheckException(CombineCheckError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        try {
          final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
          return CombineCheck.fromJson(
            Map<String, dynamic>.from(body['check'] as Map),
          );
        } on Object {
          throw const CombineCheckException(CombineCheckError.unavailable);
        }
      case 401:
        throw const CombineCheckException(CombineCheckError.unauthorized);
      case 429:
        throw const CombineCheckException(CombineCheckError.dailyLimit);
      default:
        throw const CombineCheckException(CombineCheckError.unavailable);
    }
  }
}
