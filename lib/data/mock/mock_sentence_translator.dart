import '../../domain/models/models.dart';
import '../../domain/repositories/sentence_translator.dart';

/// A stand-in for builds without the Worker, and for tests: the sentence
/// marked as translated. Real translations need the phone or the Worker.
class MockSentenceTranslator implements SentenceTranslator {
  final Duration latency;
  const MockSentenceTranslator({
    this.latency = const Duration(milliseconds: 600),
  });

  @override
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  }) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    return '(VI) ${text.trim()}';
  }
}
