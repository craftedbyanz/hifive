import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../../domain/dictation/recorded.dart';
import '../../domain/repositories/repositories.dart';

/// [RecordedPacks] from the Worker: the manifest's `dictation`, the text
/// pack under `/v1/catalog/`, and lesson audio under `/v1/media/`, signed
/// in (`worker/src/media.ts`).
class HttpRecordedPacks implements RecordedPacks {
  final Uri baseUrl;
  final http.Client _client;
  HttpRecordedPacks(this.baseUrl, {http.Client? client})
    : _client = client ?? http.Client();

  @override
  Future<DictionaryPackInfo?> latest(String lang) async {
    final res = await _client
        .get(baseUrl.resolve('/v1/catalog/manifest'))
        .timeout(const Duration(seconds: 20));
    if (res.statusCode == 404) return null;
    if (res.statusCode != 200) throw http.ClientException('${res.statusCode}');
    final manifest =
        jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    final pack =
        (manifest['dictation'] as Map<String, dynamic>?)?[lang]
            as Map<String, dynamic>?;
    if (pack == null) return null;
    return DictionaryPackInfo(
      pair: lang,
      version: pack['version'] as int,
      path: pack['path'] as String,
      bytes: pack['bytes'] as int,
      sha256: pack['sha256'] as String,
    );
  }

  @override
  Future<List<int>> download(DictionaryPackInfo pack) async {
    final res = await _client
        .get(baseUrl.resolve('/v1/catalog/${pack.path}'))
        .timeout(const Duration(minutes: 3));
    if (res.statusCode != 200) throw http.ClientException('${res.statusCode}');
    return res.bodyBytes;
  }

  @override
  Future<List<int>> audio(
    RecordedLesson lesson, {
    required String idToken,
    void Function(double)? progress,
  }) async {
    final request = http.Request(
      'GET',
      baseUrl.resolve('/v1/media/${lesson.audio}'),
    )..headers['authorization'] = 'Bearer $idToken';
    final res = await _client
        .send(request)
        .timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      await res.stream.drain<void>();
      throw http.ClientException('${res.statusCode}');
    }
    final total = res.contentLength ?? lesson.bytes;
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in res.stream.timeout(const Duration(seconds: 30))) {
      bytes.add(chunk);
      if (total > 0) progress?.call((bytes.length / total).clamp(0, 1));
    }
    return bytes.takeBytes();
  }
}
