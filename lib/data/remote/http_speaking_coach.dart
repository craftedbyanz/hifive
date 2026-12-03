import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/models/models.dart';
import '../../domain/repositories/speaking_coach.dart';
import '../../domain/speaking/speaking.dart';

/// [SpeakingCoach] through the Worker's `/v1/speaking/feedback`, which asks
/// its AI layer (`worker/src/speaking.ts`).
class HttpSpeakingCoach implements SpeakingCoach {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpSpeakingCoach(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 60),
  }) : _client = client ?? http.Client();

  @override
  Future<SpeakingFeedback> feedback({
    required String? idToken,
    required Language language,
    required String level,
    required String topic,
    required List<RoundStats> rounds,
  }) async {
    if (idToken == null) {
      throw const SpeakingFeedbackException(SpeakingFeedbackError.unauthorized);
    }
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/speaking/feedback'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({
              'language': language.code,
              'level': level,
              'topic': topic,
              'rounds': [
                for (final r in rounds)
                  {'seconds': r.length.inSeconds, 'transcript': r.transcript},
              ],
            }),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const SpeakingFeedbackException(SpeakingFeedbackError.unavailable);
    } on SocketException {
      throw const SpeakingFeedbackException(SpeakingFeedbackError.unavailable);
    } on http.ClientException {
      throw const SpeakingFeedbackException(SpeakingFeedbackError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        try {
          final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
          return SpeakingFeedback.fromJson(
            Map<String, dynamic>.from(body['feedback'] as Map),
          );
        } on Object {
          throw const SpeakingFeedbackException(
            SpeakingFeedbackError.unavailable,
          );
        }
      case 400:
        throw const SpeakingFeedbackException(SpeakingFeedbackError.length);
      case 401:
        throw const SpeakingFeedbackException(
          SpeakingFeedbackError.unauthorized,
        );
      case 429:
        throw const SpeakingFeedbackException(SpeakingFeedbackError.dailyLimit);
      default:
        throw const SpeakingFeedbackException(
          SpeakingFeedbackError.unavailable,
        );
    }
  }
}
