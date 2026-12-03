import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/models/models.dart';
import '../../domain/reading/reading.dart';
import '../../domain/repositories/recall_checker.dart';

/// [RecallChecker] through the Worker's `/v1/reading/recall`, which asks
/// its AI layer (`worker/src/reading.ts`).
class HttpRecallChecker implements RecallChecker {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpRecallChecker(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 60),
  }) : _client = client ?? http.Client();

  @override
  Future<ReadingRecall> check({
    required String? idToken,
    required Language language,
    required String level,
    required String title,
    required String text,
    required List<String> questions,
    required String summary,
  }) async {
    if (idToken == null) {
      throw const RecallCheckException(RecallCheckError.unauthorized);
    }
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/reading/recall'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'language': language.code,
              'level': level,
              'title': title,
              'text': text,
              'questions': questions,
              'summary': summary,
            }),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const RecallCheckException(RecallCheckError.unavailable);
    } on SocketException {
      throw const RecallCheckException(RecallCheckError.unavailable);
    } on http.ClientException {
      throw const RecallCheckException(RecallCheckError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        try {
          final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
          return ReadingRecall.fromJson(
            Map<String, dynamic>.from(body['recall'] as Map),
          );
        } on Object {
          throw const RecallCheckException(RecallCheckError.unavailable);
        }
      case 400:
        throw const RecallCheckException(RecallCheckError.length);
      case 401:
        throw const RecallCheckException(RecallCheckError.unauthorized);
      case 429:
        throw const RecallCheckException(RecallCheckError.dailyLimit);
      default:
        throw const RecallCheckException(RecallCheckError.unavailable);
    }
  }
}
