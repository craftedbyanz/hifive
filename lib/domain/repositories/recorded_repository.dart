import '../dictation/dictation.dart';
import '../dictation/recorded.dart';
import 'dictionary_repository.dart' show DictionaryPackInfo;

/// The recorded dictation lessons of one language, from the text pack on
/// the device.
abstract interface class RecordedIndex {
  int get version;

  /// Every course, easiest first.
  Future<List<RecordedCourse>> courses();

  /// The lessons of [course], in section and lesson order.
  Future<List<RecordedLesson>> lessons(int course);

  /// The lesson [id], or null when the pack has none.
  Future<RecordedLesson?> lesson(int id);

  /// The sentences of [lesson], each with its start and end in the audio.
  Future<List<DictationSentence>> sentences(int lesson);

  void close();
}

/// Where the recorded lessons come from: the Worker. A pack's `pair` is
/// the language code.
abstract interface class RecordedPacks {
  /// The newest text pack for [lang], or null when the server has none.
  Future<DictionaryPackInfo?> latest(String lang);

  /// The gzipped text pack.
  Future<List<int>> download(DictionaryPackInfo pack);

  /// [lesson]'s audio, signed in; [progress] hears the share received,
  /// 0–1. Throws when it can't be fetched.
  Future<List<int>> audio(
    RecordedLesson lesson, {
    required String idToken,
    void Function(double)? progress,
  });
}

/// The text packs and downloaded audio on the device: reference data,
/// never synced; losing it only means downloading it again.
abstract interface class RecordedStore {
  /// The installed pack for [lang], or null.
  Future<RecordedIndex?> open(String lang);

  /// Checks [bytes] against [pack] and installs them in place of the
  /// current pack. Throws, and keeps the current pack, when they don't match.
  Future<void> install(DictionaryPackInfo pack, List<int> bytes);

  /// The downloaded audio file of [lesson], or null.
  Future<String?> audioFile(RecordedLesson lesson);

  /// Checks [bytes] against [lesson] and keeps them; returns the file. The
  /// least recently used other files go when the audio passes the cap.
  Future<String> saveAudio(RecordedLesson lesson, List<int> bytes);

  /// File names of the downloaded audio.
  Future<Set<String>> downloaded();

  /// Bytes of downloaded audio.
  Future<int> audioBytes();

  /// Deletes every downloaded audio file.
  Future<void> clearAudio();
}
