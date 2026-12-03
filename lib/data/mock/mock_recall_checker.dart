import '../../domain/models/models.dart';
import '../../domain/reading/reading.dart';
import '../../domain/repositories/recall_checker.dart';

/// A stand-in for builds without the Worker, and for tests: coverage from
/// the share of the text's longer words the summary uses. Real checks need
/// the Worker.
class MockRecallChecker implements RecallChecker {
  final Duration latency;
  const MockRecallChecker({this.latency = const Duration(milliseconds: 900)});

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
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    if (summary.trim().length < 20) {
      throw const RecallCheckException(RecallCheckError.length);
    }
    Set<String> words(String s) => {
      for (final m in RegExp(r'[a-z]{5,}').allMatches(s.toLowerCase())) m[0]!,
    };
    final key = words(text), said = words(summary);
    final coverage = key.isEmpty
        ? 0
        : (100 * key.intersection(said).length / key.length).round().clamp(
            0,
            100,
          );
    return ReadingRecall(
      coverage: coverage,
      accuracy: 80,
      answers: [for (final _ in questions) ''],
      note: 'Bạn đã nhớ lại được một phần bài. Đọc lại và chú ý các ý chính.',
    );
  }
}
