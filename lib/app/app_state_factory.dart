import '../data/data.dart';
import '../domain/models/models.dart';
import '../domain/repositories/repositories.dart';
import '../state/state.dart';

/// The composition root: builds an [AppState] with the local mock catalog
/// and English content, unless a caller passes its own implementation.
/// [store] is the device database; [legacy] is the old JSON blob, imported
/// on first launch. [includeExamples] shows three sample results, and
/// [sampleDecks] the bundled practice decks; both are test fixtures, so the
/// app (`main.dart`) turns them off and starts with hifive's catalog only.
AppState createAppState({
  required RecordStore store,
  AppRepository? legacy,
  AuthService? auth,
  SyncService? sync,
  CatalogRepository? catalog,
  DictionaryStore? dictionaryStore,
  DictionaryPacks? dictionaryPacks,
  DictionaryDetails? dictionaryDetails,
  DictionaryDetailCache? dictionaryDetailCache,
  RecordedStore? recordedStore,
  RecordedPacks? recordedPacks,
  ShareRepository? shares,
  CircleRepository? circles,
  LeaderboardRepository? leaderboards,
  bool includeExamples = false,
  bool sampleDecks = true,
  LessonRepository? lessons,
  GradingRepository? grading,
  ConversationRepository? conversation,
  DeckGenerator? deckGenerator,
  JournalReviewer? journalReviewer,
  SpeakingCoach? speakingCoach,
  SentenceChecker? sentenceChecker,
  RecallChecker? recallChecker,
  InsightRepository? insights,
  FeedbackService? feedback,
  ClipPlayer? clips,
  SpeechService? speech,
  SystemActions? system,
  DateTime Function()? now,
}) => AppState(
  store: store,
  legacy: legacy,
  auth: auth ?? MemoryAuthService(),
  syncService: sync,
  catalog: catalog,
  dictionaryStore: dictionaryStore,
  dictionaryPacks: dictionaryPacks,
  dictionaryDetails: dictionaryDetails,
  dictionaryDetailCache: dictionaryDetailCache,
  recordedStore: recordedStore,
  recordedPacks: recordedPacks,
  shares: shares,
  circles: circles,
  leaderboards: leaderboards,
  lessons: lessons ?? MockLessonRepository(),
  grading: grading ?? const MockGradingRepository(),
  conversation: conversation ?? const MockConversationRepository(),
  deckGenerator: deckGenerator ?? const MockDeckGenerator(),
  journalReviewer: journalReviewer ?? MockJournalReviewer(now: now),
  speakingCoach: speakingCoach ?? const MockSpeakingCoach(),
  sentenceChecker: sentenceChecker ?? const MockSentenceChecker(),
  recallChecker: recallChecker ?? const MockRecallChecker(),
  insights: insights ?? const MockInsightRepository(),
  decks: sampleDecks ? seedDecks() : <Deck>[],
  examples: includeExamples ? sampleHistory() : const [],
  feedback: feedback,
  clips: clips,
  speech: speech,
  system: system,
  now: now,
);
