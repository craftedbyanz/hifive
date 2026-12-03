import '../../domain/combining/combining.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/sentence_checker.dart';

/// A stand-in for builds without the Worker, and for tests: an answer
/// joining the sentences into one with an end mark scores 70 and is
/// compared with the first model answer. Real checks need the Worker.
class MockSentenceChecker implements SentenceChecker {
  final Duration latency;
  const MockSentenceChecker({this.latency = const Duration(milliseconds: 700)});

  @override
  Future<CombineCheck> check({
    required String? idToken,
    required Language language,
    required String level,
    required CombineSet set,
    required String answer,
  }) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    final one = RegExp(r'[.!?]\s*\S').allMatches(answer.trim()).isEmpty;
    return CombineCheck(
      score: one ? 70 : 40,
      correct: false,
      note: one
          ? 'Câu đã gộp thành một; so với đáp án mẫu để chỉnh cho tự nhiên hơn.'
          : 'Hãy gộp thành một câu duy nhất.',
      better: set.answers.first,
    );
  }
}
