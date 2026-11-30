import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/journal/journal.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/journal_reviewer.dart';

/// [JournalReviewer] through the Worker's `/v1/journal/review`, which asks a
/// Workers AI model (`worker/src/journal.ts`).
class HttpJournalReviewer implements JournalReviewer {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  final DateTime Function() now;
  HttpJournalReviewer(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 60),
    DateTime Function()? now,
  }) : _client = client ?? http.Client(),
       now = now ?? DateTime.now;

  @override
  Future<JournalReview> review({
    required String? idToken,
    required Language language,
    required String level,
    required String text,
  }) async {
    if (idToken == null) {
      throw const JournalReviewException(JournalReviewError.unauthorized);
    }
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/journal/review'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'language': language.code,
              'level': level,
              'text': text,
            }),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const JournalReviewException(JournalReviewError.unavailable);
    } on SocketException {
      throw const JournalReviewException(JournalReviewError.unavailable);
    } on http.ClientException {
      throw const JournalReviewException(JournalReviewError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
        try {
          return JournalReview.fromJson(
            Map<String, dynamic>.from(body['review'] as Map),
            at: now(),
          );
        } on Object {
          throw const JournalReviewException(JournalReviewError.unavailable);
        }
      case 400:
        throw const JournalReviewException(JournalReviewError.length);
      case 401:
        throw const JournalReviewException(JournalReviewError.unauthorized);
      case 429:
        throw const JournalReviewException(JournalReviewError.dailyLimit);
      default:
        throw const JournalReviewException(JournalReviewError.unavailable);
    }
  }
}
