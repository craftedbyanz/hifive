import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../domain/repositories/dictionary_repository.dart';

/// [DictionaryDetails] from the Worker's `/v1/dictionary/<pair>`
/// (`worker/src/dictionary.ts`), signed in.
class HttpDictionaryDetails implements DictionaryDetails {
  final Uri baseUrl;
  final http.Client _client;
  final Duration timeout;
  HttpDictionaryDetails(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 15),
  }) : _client = client ?? http.Client();

  @override
  Future<Map<String, DictionaryDetailBody>> fetch({
    required String pair,
    required List<String> keys,
    required String idToken,
  }) async {
    if (keys.isEmpty) return const {};
    final http.Response res;
    try {
      res = await _client
          .get(
            baseUrl
                .resolve('/v1/dictionary/$pair')
                .replace(queryParameters: {'key': keys}),
            headers: {'authorization': 'Bearer $idToken'},
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    } on SocketException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    } on http.ClientException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    }
    switch (res.statusCode) {
      case 200:
        final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map;
        final words = (body['words'] as Map?) ?? const {};
        return {
          for (final MapEntry(:key, :value) in words.entries)
            if (key is String && value is Map && value['version'] is int)
              key: DictionaryDetailBody(
                value['version'] as int,
                jsonEncode(value['entries'] ?? const []),
              ),
        };
      case 401:
        throw const DictionaryDetailException(
          DictionaryDetailError.unauthorized,
        );
      case 429:
        throw const DictionaryDetailException(DictionaryDetailError.dailyLimit);
      default:
        throw const DictionaryDetailException(
          DictionaryDetailError.unavailable,
        );
    }
  }

  @override
  Future<void> reportMisses({
    required String pair,
    required int version,
    required List<String> queries,
    required String idToken,
  }) async {
    if (queries.isEmpty) return;
    final http.Response res;
    try {
      res = await _client
          .post(
            baseUrl.resolve('/v1/dictionary/$pair/misses'),
            headers: {
              'authorization': 'Bearer $idToken',
              'content-type': 'application/json',
            },
            body: jsonEncode({'version': version, 'queries': queries}),
          )
          .timeout(timeout);
    } on TimeoutException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    } on SocketException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    } on http.ClientException {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    }
    if (res.statusCode == 200) return;
    throw DictionaryDetailException(
      res.statusCode == 401
          ? DictionaryDetailError.unauthorized
          : DictionaryDetailError.unavailable,
    );
  }
}
