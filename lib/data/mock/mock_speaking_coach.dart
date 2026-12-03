import '../../domain/models/models.dart';
import '../../domain/repositories/speaking_coach.dart';
import '../../domain/speaking/speaking.dart';

/// A stand-in for builds without the Worker, and for tests: scores from the
/// rounds' words a minute and fillers, no tips. Real feedback needs the
/// Worker's model.
class MockSpeakingCoach implements SpeakingCoach {
  final Duration latency;
  const MockSpeakingCoach({this.latency = const Duration(milliseconds: 900)});

  @override
  Future<SpeakingFeedback> feedback({
    required String? idToken,
    required Language language,
    required String level,
    required String topic,
    required List<RoundStats> rounds,
  }) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    final words = rounds.fold(0, (n, r) => n + r.words);
    if (words < 5) {
      throw const SpeakingFeedbackException(SpeakingFeedbackError.length);
    }
    final last = rounds.last;
    final fluency = (last.wordsPerMinute - 4 * last.fillers).clamp(30, 95);
    return SpeakingFeedback(
      fluency: fluency,
      vocabulary: 75,
      grammar: 75,
      progress:
          rounds.length > 1 && last.wordsPerMinute > rounds.first.wordsPerMinute
          ? 'Vòng cuối nói nhanh và trôi chảy hơn vòng đầu.'
          : 'Hãy thử nói liền mạch hơn ở các vòng sau.',
      summary: 'Bạn đã nói đủ ba vòng, rất tốt! Luyện tiếp mỗi ngày nhé.',
    );
  }
}
