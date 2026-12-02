/// Recorded "Nghe – Chép" lessons (docs/dictation-plan.md): real voices
/// with a transcript timed sentence by sentence, built by vilex's
/// `dictation`. The text pack is on the device; a lesson's audio is
/// downloaded when it is opened.
library;

/// A group of lessons (`toeic`, `ielts-listening`, …) and how many it has.
class RecordedCourse {
  final int id, lessons;
  final String slug, title;
  const RecordedCourse({
    required this.id,
    required this.slug,
    required this.title,
    required this.lessons,
  });
}

/// One recorded lesson: its section's title, its level (CEFR, or null),
/// length, sentence count, and its audio's path under `/v1/media/` with
/// size and hex SHA-256.
class RecordedLesson {
  final int id, sort, ms, sentences, bytes;
  final String title, section, audio, sha256;
  final String? level;
  const RecordedLesson({
    required this.id,
    required this.title,
    required this.section,
    this.sort = 0,
    this.level,
    required this.ms,
    required this.sentences,
    required this.audio,
    required this.bytes,
    required this.sha256,
  });

  /// The audio's file name, which carries its content hash.
  String get file => audio.split('/').last;
}

/// How far the learner got in a recorded lesson on this device: the next
/// sentence to do, and the best lesson accuracy when it was finished.
class RecordedProgress {
  final int next;
  final int? best;
  const RecordedProgress({this.next = 0, this.best});

  bool get finished => best != null;

  Map<String, Object?> toJson() => {'n': next, if (best != null) 'b': best};

  static RecordedProgress fromJson(Object? json) {
    if (json is! Map) return const RecordedProgress();
    final n = json['n'], b = json['b'];
    return RecordedProgress(next: n is int ? n : 0, best: b is int ? b : null);
  }
}

/// `m:ss` of [ms].
String recordedLength(int ms) {
  final s = (ms / 1000).round();
  return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
}
