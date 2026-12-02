import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/community/community.dart';
import '../../domain/repositories/repositories.dart';

/// [LeaderboardRepository] over HTTPS to the Worker at [baseUrl].
class HttpLeaderboardRepository implements LeaderboardRepository {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpLeaderboardRepository(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 20),
  }) : _client = client ?? http.Client();

  Future<Map<String, dynamic>> _call(
    String method,
    String path,
    String idToken, [
    Object? body,
  ]) async {
    final request = http.Request(method, baseUrl.resolve(path))
      ..headers['authorization'] = 'Bearer $idToken'
      ..headers['content-type'] = 'application/json';
    if (body != null) request.body = jsonEncode(body);
    final http.Response res;
    try {
      res = await http.Response.fromStream(
        await _client.send(request).timeout(timeout),
      );
    } on TimeoutException {
      throw const ShareException(ShareError.unavailable);
    } on SocketException {
      throw const ShareException(ShareError.unavailable);
    } on http.ClientException {
      throw const ShareException(ShareError.unavailable);
    }
    return switch (res.statusCode) {
      200 => Map<String, dynamic>.from(
        jsonDecode(utf8.decode(res.bodyBytes)) as Map,
      ),
      404 => throw const ShareException(ShareError.notFound),
      401 => throw const ShareException(ShareError.unauthorized),
      429 => throw const ShareException(ShareError.tooMany),
      400 || 413 => throw const ShareException(ShareError.rejected),
      _ => throw const ShareException(ShareError.unavailable),
    };
  }

  @override
  Future<Leaderboard> board(
    String idToken,
    LeaderBoard board,
    String period,
  ) async => Leaderboard.fromJson(
    await _call(
      'GET',
      '/v1/leaderboard?board=${board.name}&period=$period',
      idToken,
    ),
  );

  @override
  Future<void> setJoined(String idToken, bool on, List<String> periods) =>
      _call('PUT', '/v1/leaderboard/me', idToken, {
        'on': on,
        'periods': periods,
      });

  @override
  Future<Leaderboard> circleBoard(
    String idToken,
    String id,
    LeaderBoard board,
    String period,
  ) async => Leaderboard.fromJson(
    await _call(
      'GET',
      '/v1/circles/$id/leaderboard?board=${board.name}&period=$period',
      idToken,
    ),
  );
}
