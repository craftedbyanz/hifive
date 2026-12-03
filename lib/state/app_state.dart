import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';

import '../core/services/clip_player.dart';
import '../core/services/feedback_service.dart';
import '../core/services/speech.dart';
import '../core/services/system_actions.dart';
import '../core/services/translation.dart';
import '../domain/activity/activity.dart';
import '../domain/coach/coach.dart';
import '../domain/combining/combining.dart';
import '../domain/community/community.dart';
import '../domain/dictation/dictation.dart';
import '../domain/dictation/recorded.dart';
import '../domain/dictionary/dictionary.dart';
import '../domain/game/game.dart';
import '../domain/garden/garden.dart';
import '../domain/journal/journal.dart';
import '../domain/listening/listening.dart';
import '../domain/models/models.dart';
import '../domain/reading/reading.dart';
import '../domain/repositories/repositories.dart';
import '../domain/speaking/speaking.dart';
import '../domain/speech/spoken.dart';
import '../domain/sync/sync.dart';
import '../domain/vocab/vocab.dart';
import 'app_records.dart';

class AppState extends ChangeNotifier {
  /// The device database, the app's source of truth.
  final RecordStore store;

  /// The JSON blob saved before records, imported once on first launch.
  final AppRepository? legacy;
  final AuthService auth;

  /// The sync API, or null when the build has no API address; then nothing
  /// syncs and signing out keeps local data.
  final SyncService? syncService;

  /// hifive's word catalog on the server; null keeps only the bundled decks.
  final CatalogRepository? catalog;

  /// Installed dictionary packs (docs/dictionary-plan.md); null in tests
  /// that don't look words up.
  final DictionaryStore? dictionaryStore;

  /// The server's dictionary packs; null when the build has no server, so
  /// only hifive's own words are found.
  final DictionaryPacks? dictionaryPacks;

  /// The server's full entries (definitions, explanations, examples), read
  /// signed in when a word is opened; null when the build has no server.
  final DictionaryDetails? dictionaryDetails;

  /// Full entries kept on the device once fetched; null keeps none.
  final DictionaryDetailCache? dictionaryDetailCache;

  /// Installed recorded dictation packs and downloaded lesson audio
  /// (docs/dictation-plan.md); null in tests that don't use them.
  final RecordedStore? recordedStore;

  /// The server's recorded dictation packs and audio; null when the build
  /// has no server.
  final RecordedPacks? recordedPacks;

  /// Plays a recorded dictation sentence.
  final ClipPlayer clips;

  /// Records the learner and recognises what they say, on the phone.
  final SpeechService speech;

  /// AI feedback on 4-3-2 talks.
  final SpeakingCoach speakingCoach;

  /// The AI's check of combined sentences.
  final SentenceChecker sentenceChecker;

  /// The AI's check of what was recalled of a text.
  final RecallChecker recallChecker;
  final SentenceTranslator sentenceTranslator;
  final DeviceTranslation deviceTranslation;

  /// Decks shared by link or code; null when the build has no server, which
  /// hides sharing.
  final ShareRepository? shares;

  /// Study groups and classes; null when the build has no server.
  final CircleRepository? circles;

  /// The leaderboards on the server; null offline.
  final LeaderboardRepository? leaderboards;

  /// Codes of the learner's decks shared by link, by deck id.
  Map<String, String> sharedDecks = {};

  /// Ids of the learner's shared decks that Explore lists.
  Set<String> publicDecks = {};

  /// Whether the learner agreed to the community rules, asked the first
  /// time they make a deck public.
  bool communityRules = false;

  /// Whether the learner is on the app-wide leaderboards, by their name.
  bool leaderboardJoined = false;

  /// Catalog decks cached on the device, shown beside the bundled ones.
  List<Deck> _catalogDecks = const [];

  /// Listening sources from the cached catalogs, by language code.
  final _listening = <String, List<ListeningSource>>{};

  /// The studied language's listening sources.
  List<ListeningSource> get listening => _listening[language.code] ?? const [];
  set listening(List<ListeningSource> sources) =>
      _listening[language.code] = sources;

  /// What the learner listened to, by video and day.
  ListenLog listenLog = ListenLog();

  /// Every deck the learner did not make.
  List<Deck> get _allBuiltIn => [..._builtIn, ..._catalogDecks];
  final LessonRepository lessons;
  final GradingRepository grading;
  final ConversationRepository conversation;
  final DeckGenerator deckGenerator;
  final JournalReviewer journalReviewer;
  final InsightRepository insights;
  final FeedbackService feedback;
  final SystemActions system;
  final DateTime Function() now;
  final List<Deck> _builtIn;

  final List<StudySession> _examples;

  /// Wires the state to its services. `lib/app/app_state_factory.dart` picks
  /// the implementations, so this layer never imports `lib/data`. [decks]
  /// are the built-in decks; [examples] are sample results shown but never
  /// stored.
  AppState({
    required this.store,
    this.legacy,
    required this.auth,
    this.syncService,
    this.catalog,
    this.dictionaryStore,
    this.dictionaryPacks,
    this.dictionaryDetails,
    this.dictionaryDetailCache,
    this.recordedStore,
    this.recordedPacks,
    this.shares,
    this.circles,
    this.leaderboards,
    required this.lessons,
    required this.grading,
    required this.conversation,
    required this.deckGenerator,
    required this.journalReviewer,
    SpeakingCoach? speakingCoach,
    SentenceChecker? sentenceChecker,
    RecallChecker? recallChecker,
    SentenceTranslator? sentenceTranslator,
    DeviceTranslation? deviceTranslation,
    required this.insights,
    required List<Deck> decks,
    List<StudySession> examples = const [],
    FeedbackService? feedback,
    ClipPlayer? clips,
    SpeechService? speech,
    SystemActions? system,
    DateTime Function()? now,
  }) : _builtIn = List.unmodifiable(decks),
       _examples = examples,
       // A copy: adding a deck must never add it to hifive's own.
       allDecks = [...decks],
       history = [...examples],
       feedback = feedback ?? PlatformFeedback(),
       clips = clips ?? PlatformClipPlayer(),
       speech = speech ?? PlatformSpeech(),
       speakingCoach = speakingCoach ?? const _NoSpeakingCoach(),
       sentenceChecker = sentenceChecker ?? const _NoSentenceChecker(),
       recallChecker = recallChecker ?? const _NoRecallChecker(),
       sentenceTranslator = sentenceTranslator ?? const _NoTranslator(),
       deviceTranslation = deviceTranslation ?? PlatformTranslation(),
       system = system ?? const PlatformSystemActions(),
       now = now ?? DateTime.now {
    _clock = HlcClock(node: _deviceId, now: this.now);
    user = auth.current;
    _authChanges = auth.changes.listen(_onUser);
  }
  // Glass, the look every Home measurement was made with; the reference's
  // default for a new account was not seen.
  String name = 'An',
      level = 'A1',
      appearance = 'Glass',
      inputColor = 'Default',
      voice = 'Aaron',
      difficulty = 'Dễ',
      chatTone = 'Thoải mái',
          // The interface language code, or empty to follow the device.
          // Vietnamese until the learner picks another (15 November 2026).
          appLanguage =
          'vi';
  bool showHints = false, chatFree = true, sound = true, haptic = true;

  /// The language being studied. Only languages whose course has content
  /// can be chosen; English is the default for data saved before courses.
  Language language = Language.english;

  /// The conversation settings tip showed on the first visit (1 November)
  /// and not on a later one, so it stays dismissed once closed.
  bool chatTipSeen = false;
  int bestScore = 0, gamesPlayed = 0, totalXp = 0;

  /// Each finished game, oldest first, for Ôn tập.
  List<GameResult> gameResults = [];
  List<StudyMode> modeOrder = [
    StudyMode.writing,
    StudyMode.grammar,
    StudyMode.conversation,
  ];

  /// Every deck, of every language.
  List<Deck> allDecks;

  /// The decks of the studied language: what flashcards, reviews, games,
  /// the garden and word counts see.
  List<Deck> get decks =>
      List.unmodifiable(allDecks.where((d) => d.language == language.code));

  /// The id of the studied language's saved words deck.
  String get savedId => savedDeckId(language.code);
  List<StudySession> history;

  /// The species the next study tree grows as.
  String studySpecies = defaultSpecies;

  /// Tags the learner made; [builtInTags] come first in [focusTags].
  List<FocusTag> customTags = const [];

  /// The tag the last focus session used, offered for the next one.
  String focusTag = defaultTag;

  /// Finished focus sessions, oldest first.
  List<FocusSession> focusSessions = [];

  /// Ratings of new or due cards, oldest first, before the once-a-day rule.
  List<StudyCredit> studyCredits = [];

  /// Every rating with the card's status before it, for memory insight.
  List<Rated> rated = [];

  /// Every review event, also of words no card holds now (a deleted deck's),
  /// so a word added again comes back with its memory.
  List<ReviewEvent> reviewLog = [];

  MemoryInsight get memoryInsight =>
      MemoryInsight.of(uniqueWords.values, _ratedHere, now());

  /// Ratings of the studied language's cards.
  List<Rated> get _ratedHere {
    final ids = {for (final w in decks.expand((d) => d.words)) w.id};
    return [
      for (final r in rated)
        if (ids.contains(r.event.wordId)) r,
    ];
  }

  /// The log of ratings for [word] (any card holding the same word).
  List<ReviewEvent> historyOf(FlashWord word) {
    final key = wordKey(word.word);
    final ids = {
      for (final w in decks.expand((d) => d.words))
        if (wordKey(w.word) == key) w.id,
    };
    return [
      for (final r in rated)
        if (r.event.word == key || ids.contains(r.event.wordId)) r.event,
    ]..sort((a, b) => b.at.compareTo(a.at));
  }

  late DateTime firstUse = now();
  Map<String, dynamic>? gameResume;
  String? storageError;

  /// The signed-in learner, or null while the app is used without an
  /// account. Local data stays on the device either way until sync exists.
  AuthUser? user;
  late final StreamSubscription<AuthUser?> _authChanges;

  /// Whether the account finished onboarding (name, level, goals). A synced
  /// setting, so a second device signing in skips it.
  bool onboarded = false;

  /// Learning goals picked during onboarding, as [learningGoals] ids.
  List<String> goals = const [];

  /// When this device last finished a sync with the account, if ever.
  DateTime? lastSyncedAt;

  /// Why the last sync failed, or null after a success.
  SyncError? syncError;
  bool syncing = false;
  Future<void>? _syncing;
  bool _syncAgain = false;
  Timer? _syncSoon, _syncEvery;

  /// How long after a change the app syncs, so a burst of changes such as a
  /// review session costs one request.
  static const syncDelay = Duration(seconds: 20);
  static const syncInterval = Duration(minutes: 5);

  /// Set once [load] finished; sync waits for it, so it never runs with a
  /// temporary device id or unread data.
  bool _loaded = false;

  bool get syncEnabled => _loaded && syncService != null && user != null;

  /// This install's id, saved on [load]. It names the device in HLC stamps.
  late String _deviceId = uuidV7(now());
  late HlcClock _clock;
  final _pending = <SyncRecord>[];
  Future<void> _writes = Future.value();

  /// A new id that won't collide with ids made on other devices.
  String newId() => uuidV7(now());

  /// Reads the records, importing the old JSON blob on first launch. Any
  /// failure leaves the defaults whole and stops saving, so unreadable data
  /// is never overwritten.
  Future<void> load() async {
    try {
      final saved = await store.meta('deviceId');
      if (saved == null) {
        await store.setMeta('deviceId', _deviceId);
      } else {
        _deviceId = saved;
        _clock = HlcClock(node: _deviceId, now: now, last: _clock.last);
      }
      var records = await store.loadAll();
      if (records.isEmpty && await store.meta('legacyImported') == null) {
        final blob = await legacy?.load();
        if (blob != null) {
          records = importLegacy(
            blob,
            builtIn: _builtIn,
            deviceId: _deviceId,
            stamp: _clock.tick,
            now: now(),
          );
          await store.write(records);
        }
        await store.setMeta('legacyImported', '1');
      }
      _catalogDecks = await _cachedCatalog();
      final restored = restore(
        records,
        builtIn: _allBuiltIn,
        examples: _examples,
        deviceId: _deviceId,
      );
      _clock.receive(restored.latest);
      _apply(restored);
      if (!restored.hasOwnFirstUse) {
        _put(AppKinds.firstUse, _deviceId, {'at': firstUse.toIso8601String()});
        await store.write(_takePending());
      }
      if (user case final AuthUser u) {
        final at = await store.meta(_lastSyncKey(u.uid));
        lastSyncedAt = at == null ? null : DateTime.tryParse(at);
      }
      _loaded = true;
      listenTab = (int.tryParse(await store.meta('listenTab') ?? '') ?? 0)
          .clamp(0, 1);
      await _openDictionary();
      if (user != null) _startSyncing();
      unawaited(refreshCatalog());
      unawaited(refreshDictionary());
      unawaited(checkAssignments());
    } catch (_) {
      // Unreadable or mistyped data must not stop the app from opening.
      _pending.clear();
      storageError =
          'Không thể đọc dữ liệu đã lưu. Dữ liệu gốc chưa bị ghi đè.';
    }
    _syncFeedback();
  }

  static const catalogCheckEvery = Duration(hours: 20);

  /// Every language's cached catalog decks, and fills [_listening].
  Future<List<Deck>> _cachedCatalog() async {
    final out = <Deck>[];
    for (final l in Language.values) {
      final text = await store.meta('catalog:${l.code}');
      if (text == null) continue;
      try {
        final decks = parseCatalog(text, language: l.code);
        _listening[l.code] = parseListening(text);
        out.addAll(decks);
      } on Object {
        // An unreadable pack is fetched again.
      }
    }
    return out;
  }

  /// Fetches a newer catalog pack of the studied language, about once a
  /// day, and shows its decks. Offline or failing, it keeps what is cached;
  /// nothing is lost.
  Future<void> refreshCatalog({bool force = false}) =>
      _catalogRefresh ??= _refreshCatalog(force: force)
          .whenComplete(() => _catalogRefresh = null);
  Future<void>? _catalogRefresh;

  /// Languages the server has no catalog for yet.
  final _noCatalog = <String>{};

  /// Whether the studied language has no catalog yet, so no listening
  /// sources: "Sắp ra mắt" rather than a failed download.
  bool get catalogSoon => _noCatalog.contains(language.code);

  Future<void> _refreshCatalog({required bool force}) async {
    final repo = catalog;
    if (repo == null || storageError != null) return;
    final lang = language.code;
    try {
      final checked = DateTime.tryParse(
        await store.meta('catalogChecked:$lang') ?? '',
      );
      if (!force &&
          checked != null &&
          now().difference(checked) < catalogCheckEvery) {
        return;
      }
      final latest = await repo.latestVersion(lang);
      // A server without a catalog yet is asked again next launch.
      if (latest == null) {
        if (_noCatalog.add(lang) && !_disposed) notifyListeners();
        return;
      }
      _noCatalog.remove(lang);
      await store.setMeta('catalogChecked:$lang', now().toIso8601String());
      final have = int.tryParse(await store.meta('catalogVersion:$lang') ?? '');
      if (latest == have) return;
      final text = await repo.pack(lang, latest);
      final decks = parseCatalog(text, language: lang);
      _listening[lang] = parseListening(text);
      await store.setMeta('catalog:$lang', text);
      await store.setMeta('catalogVersion:$lang', '$latest');
      await flush();
      _catalogDecks = [
        for (final d in _catalogDecks)
          if (d.language != lang) d,
        ...decks,
      ];
      _apply(
        restore(
          await store.loadAll(),
          builtIn: _allBuiltIn,
          examples: _examples,
          deviceId: _deviceId,
        ),
      );
      notifyListeners();
    } on Object {
      // The catalog is extra; the bundled decks keep working without it.
    }
  }

  // ---- Dictionary (docs/dictionary-plan.md) ----

  /// The installed pack for the studied language, once opened.
  DictionaryIndex? _pack;

  /// Whether a pack is being downloaded or installed now.
  bool dictionaryDownloading = false;

  /// Words looked up lately on this device, newest first. Not synced.
  List<String> recentLookups = const [];

  static const dictionaryCheckEvery = Duration(hours: 20);

  /// Where recent lookups are kept: one list a pack, English's under its
  /// first name.
  String get _recentKey => language == Language.english
      ? 'dictionaryRecent'
      : 'dictionaryRecent:$dictionaryPair';

  /// The pack pair for the studied language: hifive explains words in
  /// Vietnamese.
  String get dictionaryPair => '${language.code}-vi';

  /// The installed pack's version, sent with missed words.
  int? _packVersion;

  /// The export whose full entries the server holds for the installed pack:
  /// entries kept from another export are asked again.
  int? _detailsVersion;

  /// Whether the full dictionary is on the device; without it only hifive's
  /// own words are found.
  bool get dictionaryReady => _pack != null;

  /// The pair of the pack [_openDictionary] last opened.
  String? _openPair;

  Future<void> _openDictionary() async {
    _openPair = dictionaryPair;
    recentLookups = const [];
    try {
      final raw = await store.meta(_recentKey);
      if (raw != null) {
        recentLookups = (jsonDecode(raw) as List).cast<String>();
      }
      // Lookups meanwhile find hifive's own words, never a closed pack.
      final old = _pack;
      _pack = null;
      old?.close();
      final opened = await dictionaryStore?.open(dictionaryPair);
      if (_disposed) return opened?.close();
      // Another open finished first: this one is newer.
      _pack?.close();
      _pack = opened;
      _packVersion = _pack == null
          ? null
          : await dictionaryStore?.version(dictionaryPair);
      _detailsVersion = _pack == null
          ? null
          : await dictionaryStore?.detailsVersion(dictionaryPair);
    } on Object {
      // The pack is reference data: unreadable, it is downloaded again.
      final open = _pack;
      _pack = null;
      try {
        open?.close();
      } on Object {
        // Already unusable.
      }
    }
  }

  /// The studied language changed, here or on another device: open its
  /// dictionary, and download it when the device has none.
  void _followLanguage() {
    if (_loaded && _openPair != null && _openPair != dictionaryPair) {
      unawaited(_switchDictionary());
      // A refresh for the language left behind finishes first.
      unawaited(
        (_catalogRefresh ?? Future<void>.value()).then((_) {
          if (!_disposed) return refreshCatalog();
        }),
      );
    }
  }

  Future<void> _switchDictionary() async {
    _openPair = dictionaryPair;
    // A download for the language left behind finishes first.
    await _dictionaryRefresh;
    if (_disposed) return;
    await _openDictionary();
    if (_disposed) return;
    notifyListeners();
    await refreshDictionary();
  }

  /// Downloads a newer dictionary pack about once a day, or when none is
  /// installed. Offline or failing, it keeps the installed one.
  Future<void> refreshDictionary({bool force = false}) =>
      _dictionaryRefresh ??= _refreshDictionary(force: force)
          .whenComplete(() => _dictionaryRefresh = null);
  Future<void>? _dictionaryRefresh;

  Future<void> _refreshDictionary({required bool force}) async {
    final packs = dictionaryPacks, local = dictionaryStore;
    if (packs == null || local == null) return;
    final pair = dictionaryPair;
    try {
      final checked = DateTime.tryParse(
        await store.meta('dictionaryChecked:$pair') ?? '',
      );
      if (!force &&
          _pack != null &&
          checked != null &&
          now().difference(checked) < dictionaryCheckEvery) {
        return;
      }
      final latest = await packs.latest(pair);
      if (latest == null) return;
      await store.setMeta('dictionaryChecked:$pair', now().toIso8601String());
      if (_pack != null && await local.version(pair) == latest.version) return;
      dictionaryDownloading = true;
      notifyListeners();
      final bytes = await packs.download(latest);
      await local.install(latest, bytes);
      await _openDictionary();
    } on Object {
      // Offline or a bad download: the installed pack, if any, stays.
    } finally {
      if (dictionaryDownloading) {
        dictionaryDownloading = false;
        notifyListeners();
      }
    }
  }

  /// Everything the dictionary has on [word] (definitions, Vietnamese
  /// explanations, examples, synonyms), from the device when it was fetched
  /// for the installed pack, else from the server when signed in. Offline,
  /// signed out or over the day's limit, it gives what the device kept from
  /// an earlier pack, or an empty list.
  Future<List<DictDetail>> dictionaryDetail(String word) async {
    final key = dictKey(word), pair = dictionaryPair;
    final cache = dictionaryDetailCache, server = dictionaryDetails;
    DictionaryDetailBody? kept;
    try {
      kept = await cache?.read(pair, key);
    } on Object {
      kept = null;
    }
    if (kept != null && kept.version == _detailsVersion) {
      return DictDetail.listFromJson(jsonDecode(kept.json));
    }
    final token = server == null ? null : await auth.idToken();
    if (server != null && token != null) {
      try {
        final got = await server.fetch(pair: pair, keys: [key], idToken: token);
        try {
          await cache?.write(pair, got);
        } on Object {
          // Not kept: it is fetched again next time.
        }
        if (got[key] case final body?) {
          return DictDetail.listFromJson(jsonDecode(body.json));
        }
        return const [];
      } on DictionaryDetailException {
        // Offline or over the limit: what the device kept, if anything.
      }
    }
    return kept == null
        ? const []
        : DictDetail.listFromJson(jsonDecode(kept.json));
  }

  /// Queries the pack had nothing for, waiting to be sent
  /// ([flushDictionaryMisses]). Kept in memory only: a few lost when the app
  /// closes offline don't matter, since misses count across learners.
  final Set<String> _misses = {};
  static const _missesKept = 20;

  /// Notes that [query] found nothing in the installed pack, for the server's
  /// list of words to add (docs/dictionary-plan.md, "Missing words").
  void noteDictionaryMiss(String query) {
    final q = query.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    if (_pack == null || q.length < 2 || q.length > 40) return;
    if (_misses.length < _missesKept) _misses.add(q);
  }

  /// Sends the noted misses when signed in; they stay for the next try if
  /// the server can't be reached.
  Future<void> flushDictionaryMisses() async {
    final server = dictionaryDetails, version = _packVersion;
    if (server == null || version == null || _misses.isEmpty) return;
    final token = await auth.idToken();
    if (token == null) return;
    final sent = [..._misses];
    try {
      await server.reportMisses(
        pair: dictionaryPair,
        version: version,
        queries: sent,
        idToken: token,
      );
      _misses.removeAll(sent);
    } on DictionaryDetailException {
      // Offline: sent with the next batch.
    }
  }

  /// hifive's own words, found before the pack and ranked above it.
  DeckDictionaryIndex get _curated => DeckDictionaryIndex(
    _allBuiltIn,
    levels: {
      for (final d in _catalogDecks)
        if (RegExp(r'-(a1|a2|b1|b2|c1|c2)-').firstMatch(d.id) case final m?)
          d.id: m.group(1)!.toUpperCase(),
    },
  );

  /// Whether the chosen voice speaks American English, so cards take the
  /// American IPA.
  bool get americanVoice => const {'Aaron', 'Nicky'}.contains(voice);

  /// Looks [query] up in hifive's words and the installed pack. A pack that
  /// can't be read is left out, so hifive's own words are still found.
  Future<DictResult> lookupWord(String query) async {
    try {
      return await DictionaryLookup([_curated, ?_pack]).lookup(query);
    } on Object {
      if (_pack == null) rethrow;
      return DictionaryLookup([_curated]).lookup(query);
    }
  }

  /// Phrases holding [word] that have their own entry, hifive's first, then
  /// the pack's; each can become a card of its own. An unreadable pack
  /// leaves only hifive's.
  Future<List<DictEntry>> phrasesFor(String word, {int limit = 12}) async {
    final key = dictKey(word);
    final seen = <String>{};
    final out = <DictEntry>[];
    for (final index in <DictionaryIndex>[_curated, ?_pack]) {
      List<DictEntry> found;
      try {
        found = await index.phrasesWith(key, limit: limit);
      } on Object {
        continue;
      }
      for (final e in found) {
        if (seen.add(dictKey(e.word))) out.add(e);
      }
    }
    return out.take(limit).toList();
  }

  /// Up to [count] example sentences for [word]'s card: its own, then those
  /// of its full entry when the device kept one (opened in the dictionary).
  /// Never asks the server, so a review costs no lookups.
  Future<List<String>> cardExamples(FlashWord word, {int count = 3}) async {
    final out = <String>[if (word.example.trim().isNotEmpty) word.example];
    final cache = dictionaryDetailCache;
    if (cache == null || out.length >= count) return out;
    DictionaryDetailBody? kept;
    try {
      kept = await cache.read(dictionaryPair, dictKey(word.word));
    } on Object {
      return out;
    }
    if (kept == null) return out;
    final details = DictDetail.listFromJson(jsonDecode(kept.json));
    final ordered = [
      ...details.where((d) => d.partOfSpeech == word.partOfSpeech),
      ...details.where((d) => d.partOfSpeech != word.partOfSpeech),
    ];
    String norm(String s) => s.trim().toLowerCase();
    final seen = {for (final e in out) norm(e)};
    for (final d in ordered) {
      for (final x in d.senses.expand((s) => s.examples)) {
        if (out.length >= count) return out;
        if (seen.add(norm(x.text))) out.add(x.text);
      }
    }
    return out;
  }

  /// Puts [word] first in [recentLookups].
  void rememberLookup(String word) {
    recentLookups = [
      word,
      ...recentLookups.where((w) => wordKey(w) != wordKey(word)),
    ].take(8).toList();
    unawaited(
      store.setMeta(_recentKey, jsonEncode(recentLookups)).catchError((_) {}),
    );
    notifyListeners();
  }

  void clearRecentLookups() {
    recentLookups = const [];
    unawaited(store.setMeta(_recentKey, '[]').catchError((_) {}));
    notifyListeners();
  }

  /// The deck that already holds [word], [deck] first, if any.
  Deck? deckWith(String word, {Deck? deck}) {
    final key = wordKey(word);
    bool has(Deck d) => d.words.any((w) => wordKey(w.word) == key);
    if (deck != null && has(deck)) return deck;
    return decks.where(has).firstOrNull;
  }

  /// The learner's own decks, which dictionary words can be added to:
  /// saved words first, never hifive's.
  List<Deck> get ownDecks {
    final builtIn = {for (final d in _allBuiltIn) d.id};
    return [
      ...decks.where((d) => d.id == savedId),
      ...decks.where((d) => d.id != savedId && !builtIn.contains(d.id)),
    ];
  }

  /// Adds [entry] to [deck], or to saved words, as a card with the meanings
  /// at [picked] or the learner's own [meaning], and the sentence the
  /// learner met it in as its [example] when there is one. Returns the card,
  /// or the deck's existing card for the same word.
  FlashWord addFromDictionary(
    DictEntry entry, {
    Deck? deck,
    List<int> picked = const [0],
    String? meaning,
    String? example,
  }) {
    final target = deck ?? _savedDeck();
    final key = wordKey(entry.word);
    final had = target.words.where((w) => wordKey(w.word) == key).firstOrNull;
    if (had != null) return had;
    final card = entry.toCard(
      id: newId(),
      picked: picked,
      meaning: meaning,
      example: example,
      american: americanVoice,
    );
    addWords(target, [card]);
    return card;
  }

  /// Makes a deck named [title] of about [count] words about it, chosen by
  /// AI for the learner's level. Each word takes its meaning, IPA and
  /// example from the dictionary (hifive's words first, then the pack); a
  /// word the dictionary doesn't know is left out, so no made-up word or
  /// meaning becomes a card. Without [add] the deck is only a draft, for
  /// the learner to pick its words before [addDeck]. Throws
  /// [GenerateException].
  Future<Deck> generateDeck({
    required String title,
    required String description,
    required int icon,
    required int count,
    bool add = true,
  }) async {
    final topic = title.trim();
    final words = await deckGenerator.suggest(
      idToken: await auth.idToken(),
      language: language,
      topic: topic,
      level: level,
      count: count,
    );
    final indexes = [_curated, ?_pack];
    final cards = <FlashWord>[];
    final seen = <String>{};
    for (final word in words) {
      if (cards.length >= count) break;
      final entry = await _meaningFor(word, indexes);
      if (entry == null || !seen.add(wordKey(entry.word))) continue;
      cards.add(entry.toCard(id: newId(), american: americanVoice));
    }
    if (cards.isEmpty) throw const GenerateException(GenerateError.noWords);
    final deck = Deck(
      id: newId(),
      title: topic,
      description: description,
      icon: icon,
      language: language.code,
      words: cards,
    );
    if (add) addDeck(deck);
    return deck;
  }

  /// Whether decks can be made from a topic on the device: the installed
  /// pack tags meanings with topics (pack 4 on).
  bool get topicDecks => _pack != null && (_packVersion ?? 0) >= 4;

  /// Makes a deck (a draft without [add]) of about [count] words on
  /// [topics] (of `dictTopics`; none
  /// means any, for "Làm tôi bất ngờ") from the dictionary pack, on the
  /// device: words at the learner's level first, none already in a deck,
  /// each card showing the meaning the topic is about. Throws
  /// [GenerateException] (`noWords`) when the pack has none left.
  Future<Deck> topicDeck({
    required List<String> topics,
    required String title,
    required String description,
    required int icon,
    required int count,
    bool add = true,
  }) async {
    final pack = _pack;
    final found = <(DictEntry, int)>[];
    try {
      for (final t in topics.isEmpty ? dictTopics : topics) {
        if (pack != null) found.addAll(await pack.onTopic(t));
      }
    } on Object {
      // An unreadable pack: what was read so far, or nothing.
    }
    final picked = pickTopicWords(
      found,
      level: level,
      count: count,
      skip: uniqueWords.keys.toSet(),
    );
    if (picked.isEmpty) throw const GenerateException(GenerateError.noWords);
    final deck = Deck(
      id: newId(),
      title: title.trim(),
      description: description,
      icon: icon,
      language: language.code,
      words: [
        for (final (entry, sense) in picked)
          entry.toCard(id: newId(), picked: [sense], american: americanVoice),
      ],
    );
    if (add) addDeck(deck);
    return deck;
  }

  /// The first entry for exactly [word] that has a meaning, if any.
  static Future<DictEntry?> _meaningFor(
    String word,
    List<DictionaryIndex> indexes,
  ) async {
    final key = dictKey(word);
    for (final index in indexes) {
      try {
        for (final e in await index.entries(key)) {
          if (!e.needsMeaning && e.senses.isNotEmpty) return e;
        }
      } on Object {
        // An unreadable pack: try the next index.
      }
    }
    return null;
  }

  /// Takes [card] out of [deck]; its reviews stay, as for any card.
  void removeWord(Deck deck, FlashWord card) {
    if (!deck.words.remove(card)) return;
    _put(RecordKind.word, card.id, null);
    commit();
  }

  void _apply(RestoredState r) {
    final s = r.settings;
    name = s['name'] as String? ?? name;
    level = s['level'] as String? ?? level;
    appearance = s['appearance'] as String? ?? appearance;
    inputColor = s['inputColor'] as String? ?? inputColor;
    voice = s['voice'] as String? ?? voice;
    difficulty = s['difficulty'] as String? ?? difficulty;
    chatTone = s['chatTone'] as String? ?? chatTone;
    appLanguage = s['appLanguage'] as String? ?? appLanguage;
    studySpecies = s['studySpecies'] as String? ?? studySpecies;
    focusTag = s['focusTag'] as String? ?? focusTag;
    newPerDay = int.tryParse(s['newPerDay'] as String? ?? '') ?? newPerDay;
    reminderOn = s['reminderOn'] as bool? ?? reminderOn;
    wordNotesOn = s['wordNotesOn'] as bool? ?? wordNotesOn;
    reminderTime = s['reminderTime'] as String? ?? reminderTime;
    journalReminderOn = s['journalReminderOn'] as bool? ?? journalReminderOn;
    wordNotesPerDay =
        int.tryParse(s['wordNotesPerDay'] as String? ?? '') ?? wordNotesPerDay;
    journalTime = s['journalTime'] as String? ?? journalTime;
    avatar = s['avatar'] as String? ?? avatar;
    customTags = s['focusTags'] as List<FocusTag>? ?? customTags;
    focusSessions = [...r.focusSessions];
    listenLog = ListenLog(r.listenDays);
    journal = {...r.journal};
    spoken = [...r.spoken];
    combined = {...r.combined};
    readings = {...r.readings};
    sharedDecks = {...r.sharedDecks};
    publicDecks = {...r.publicDecks};
    communityRules = s['communityRules'] as bool? ?? communityRules;
    leaderboardJoined = s['leaderboardJoined'] as bool? ?? leaderboardJoined;
    studyCredits = [...r.studyCredits];
    rated = [...r.rated];
    reviewLog = [...r.reviews];
    chatFree = s['chatFree'] as bool? ?? chatFree;
    showHints = s['showHints'] as bool? ?? showHints;
    chatTipSeen = s['chatTipSeen'] as bool? ?? chatTipSeen;
    onboarded = s['onboarded'] as bool? ?? onboarded;
    goals = s['goals'] as List<String>? ?? goals;
    language = r.language ?? language;
    _followLanguage();
    modeOrder = r.modeOrder ?? modeOrder;
    sound = r.sound ?? sound;
    haptic = r.haptic ?? haptic;
    gameResume = r.gameResume;
    allDecks = r.decks;
    history = r.history;
    gamesPlayed = r.gamesPlayed;
    gameResults = [...r.games];
    totalXp = r.totalXp;
    bestScore = r.bestScore;
    if (r.firstUse != null) firstUse = r.firstUse!;
  }

  void _syncFeedback() {
    if (feedback case final PlatformFeedback f) {
      f.sound = sound;
      f.haptic = haptic;
    }
  }

  /// Queues a record for the next [commit], stamped now.
  void _put(String kind, String id, Map<String, dynamic>? data) =>
      _pending.add(SyncRecord(kind, id, data, _clock.tick()));

  void _setting(String key, Object value) =>
      _put(RecordKind.setting, key, {'v': value});

  void _device(String key, Object? value) =>
      _put(RecordKind.device, key, {'v': value});

  List<SyncRecord> _takePending() {
    final batch = [..._pending];
    _pending.clear();
    return batch;
  }

  /// Notifies listeners and writes the records queued since the last commit
  /// in one transaction.
  void commit() {
    _syncFeedback();
    notifyListeners();
    if (storageError != null) {
      _pending.clear();
      return;
    }
    final batch = _takePending();
    if (batch.isEmpty) return;
    _scheduleSync(syncDelay);
    _writes = _writes.then((_) => store.write(batch)).catchError((
      Object error,
    ) {
      storageError = 'Không thể lưu thay đổi trên thiết bị.';
      notifyListeners();
    });
  }

  Future<void> flush() => _writes;

  /// Remembers which account this device's records belong to, then syncs:
  /// on first sign-in that merges the guest data into the account.
  void _onUser(AuthUser? next) {
    // A sign-in method already applied this account; the stream repeats it.
    if (next != null && next.uid == user?.uid) return;
    user = next;
    if (next != null && storageError == null) {
      _writes = _writes.then((_) => store.setMeta('accountUid', next.uid));
      _startSyncing();
    } else {
      _stopSyncing();
    }
    notifyListeners();
  }

  /// Applies the account as soon as sign-in returns, so screens and sync
  /// don't wait for the auth stream's next event.
  Future<void> _signIn(Future<AuthUser> Function() call) async =>
      _onUser(await call());

  Future<void> signInWithApple() => _signIn(auth.signInWithApple);
  Future<void> signInWithGoogle() => _signIn(auth.signInWithGoogle);
  Future<void> signInWithEmail(String email, String password) =>
      _signIn(() => auth.signInWithEmail(email.trim(), password));
  Future<void> createAccount(String email, String password) =>
      _signIn(() => auth.createAccount(email.trim(), password));
  Future<void> sendPasswordReset(String email) =>
      auth.sendPasswordReset(email.trim());

  static String _lastSyncKey(String uid) => 'lastSyncedAt:$uid';

  /// Syncs now unless it can't: signed out, no API, unreadable data. A call
  /// during a sync waits for it and runs once more, so no change is missed.
  Future<void> sync() {
    if (!syncEnabled || storageError != null) return Future.value();
    if (_syncing case final running?) {
      _syncAgain = true;
      return running;
    }
    return _syncing = _runSync().whenComplete(() => _syncing = null);
  }

  Future<void> _runSync() async {
    _syncSoon?.cancel();
    syncing = true;
    notifyListeners();
    try {
      do {
        _syncAgain = false;
        await _syncOnce();
      } while (_syncAgain && syncEnabled);
      syncError = null;
    } on SyncException catch (e) {
      syncError = e.error;
    } finally {
      syncing = false;
      notifyListeners();
    }
  }

  Future<void> _syncOnce() async {
    final account = user;
    await flush();
    final token = await auth.idToken();
    if (account == null || token == null) return;
    final outcome = await Syncer(
      store: store,
      service: syncService!,
    ).run(uid: account.uid, deviceId: _deviceId, idToken: token);
    // Later local edits must win over everything just pulled.
    _clock.receive(outcome.latest);
    if (outcome.pulled > 0) {
      await flush();
      _apply(
        restore(
          await store.loadAll(),
          builtIn: _allBuiltIn,
          examples: _examples,
          deviceId: _deviceId,
        ),
      );
      _syncFeedback();
    }
    lastSyncedAt = now();
    await store.setMeta(
      _lastSyncKey(account.uid),
      lastSyncedAt!.toIso8601String(),
    );
  }

  void _scheduleSync(Duration delay) {
    if (!syncEnabled) return;
    _syncSoon?.cancel();
    _syncSoon = Timer(delay, sync);
  }

  void _startSyncing() {
    if (!syncEnabled) return;
    _syncEvery?.cancel();
    _syncEvery = Timer.periodic(syncInterval, (_) => sync());
    sync();
  }

  void _stopSyncing() {
    _syncSoon?.cancel();
    _syncEvery?.cancel();
    _syncSoon = _syncEvery = null;
  }

  /// True while a signed-in account that hasn't onboarded on this device
  /// waits for its first sync, which may bring onboarding from another
  /// device. A failed sync ends the wait.
  bool get awaitingAccount =>
      !onboarded && syncEnabled && lastSyncedAt == null && syncError == null;

  /// Saves the answers from onboarding and opens the app.
  void completeOnboarding({
    required String name,
    required String level,
    required List<String> goals,
  }) {
    this.name = name;
    this.level = level;
    this.goals = List.unmodifiable(goals);
    onboarded = true;
    _setting('name', name);
    _setting('level', level);
    _setting('goals', goals);
    _setting('onboarded', true);
    commit();
  }

  /// The app came back to the foreground: catch up with other devices, and
  /// fetch the catalog and dictionary if a launch without network missed
  /// them (each checks at most about once a day otherwise).
  void appResumed() {
    if (user != null) _startSyncing();
    if (!_loaded) return;
    unawaited(refreshCatalog());
    unawaited(refreshDictionary());
    unawaited(checkAssignments());
  }

  /// The app is leaving the screen: push what changed while it can.
  void appPaused() {
    _stopSyncing();
    sync();
  }

  /// Tries to push every pending change before signing out. True when
  /// nothing would be lost, including when sync isn't set up.
  Future<bool> pushBeforeSignOut() async {
    if (!syncEnabled) return true;
    await sync();
    return syncError == null && (await store.dirtyRecords(limit: 1)).isEmpty;
  }

  /// Deletes the account for good: confirms the learner again ([password]
  /// for an email account), deletes the server's data, then the account,
  /// then this device's copy, and starts again as a fresh install. A failure
  /// before the account goes (cancelled, wrong password, offline) leaves
  /// everything as it was and throws [AuthException] or [SyncException];
  /// trying again is safe.
  Future<void> deleteAccount({String? password}) async {
    final account = user;
    if (account == null) return;
    await auth.reauthenticate(password: password);
    _stopSyncing();
    try {
      if (syncService case final server?) {
        final token = await auth.idToken();
        if (token != null) await server.deleteAccount(token);
      }
      await auth.deleteAccount();
    } catch (_) {
      _startSyncing();
      rethrow;
    }
    await flush();
    _pending.clear();
    await store.clearRecords();
    for (final key in [
      'accountUid',
      Syncer.cursorKey(account.uid),
      _lastSyncKey(account.uid),
    ]) {
      await store.deleteMeta(key);
    }
    _resetToDefaults();
    _put(AppKinds.firstUse, _deviceId, {'at': firstUse.toIso8601String()});
    commit();
  }

  /// Signs out. With sync set up, the account's data is on the server, so
  /// this device deletes it and starts again as a guest; without sync,
  /// local data stays, since it exists nowhere else.
  Future<void> signOut() async {
    final account = user;
    final clear = syncService != null && account != null;
    _stopSyncing();
    await auth.signOut();
    if (!clear) return;
    await flush();
    _pending.clear();
    await store.clearRecords();
    for (final key in [
      'accountUid',
      Syncer.cursorKey(account.uid),
      _lastSyncKey(account.uid),
    ]) {
      await store.deleteMeta(key);
    }
    _resetToDefaults();
    _put(AppKinds.firstUse, _deviceId, {'at': firstUse.toIso8601String()});
    commit();
  }

  /// The state of a fresh install, used after signing out.
  void _resetToDefaults() {
    name = 'An';
    level = 'A1';
    appearance = 'Glass';
    inputColor = 'Default';
    voice = 'Aaron';
    difficulty = 'Dễ';
    chatTone = 'Thoải mái';
    appLanguage = 'vi';
    studySpecies = defaultSpecies;
    focusTag = defaultTag;
    newPerDay = 10;
    reminderOn = false;
    reminderTime = '20:00';
    wordNotesOn = false;
    journalReminderOn = false;
    journalTime = '21:00';
    wordNotesPerDay = WordNotes.perDay;
    avatar = '';
    journal = {};
    customTags = const [];
    showHints = false;
    chatFree = true;
    sound = true;
    haptic = true;
    language = Language.english;
    chatTipSeen = false;
    communityRules = false;
    leaderboardJoined = false;
    onboarded = false;
    goals = const [];
    modeOrder = [StudyMode.writing, StudyMode.grammar, StudyMode.conversation];
    gameResume = null;
    firstUse = now();
    lastSyncedAt = null;
    syncError = null;
    _apply(
      restore(
        const [],
        builtIn: _allBuiltIn,
        examples: _examples,
        deviceId: _deviceId,
      ),
    );
    _syncFeedback();
  }

  /// Set by [dispose]: work still running afterwards must not notify.
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    _recorded?.close();
    _pack?.close();
    _pack = null;
    unawaited(clips.stop());
    _stopSyncing();
    _authChanges.cancel();
    super.dispose();
  }

  void complete(StudySession session) {
    if (!history.any((s) => s.id == session.id)) {
      history.insert(0, session);
      _put(RecordKind.session, session.id, sessionData(session));
      commit();
    }
  }

  /// Rates [word] 0 (Học lại) to 3 (Dễ). Every card holding the same word
  /// shares the result. [mode], [skill], [source], [ms] and [hints] describe
  /// how it was asked (see `ReviewEvent`).
  void rate(
    FlashWord word,
    int rating, {
    String mode = 'flip',
    String skill = 'meaning',
    String source = 'flashcard',
    int? ms,
    int hints = 0,
  }) {
    final at = now();
    final grows = word.isDue(at) && _waters(word, at, ms);
    final event = ReviewEvent(
      id: newId(),
      wordId: word.id,
      at: at,
      rating: rating,
      tree: grows ? studySpecies : null,
      word: wordKey(word.word),
      mode: mode,
      skill: skill,
      source: source,
      ms: ms,
      hints: hints,
    );
    if (grows) studyCredits.add(StudyCredit(word.id, at, studySpecies));
    rated.add(Rated(event, word.status));
    reviewLog.add(event);
    final key = wordKey(word.word);
    for (final w in decks.expand((d) => d.words)) {
      if (!identical(w, word) && wordKey(w.word) == key) applyReview(w, event);
    }
    applyReview(word, event);
    _put(RecordKind.review, event.id, event.toJson());
    commit();
  }

  /// Ratings that grow the garden: one per card per day.
  List<StudyCredit> get countedStudyCredits => countedCredits(studyCredits);

  /// Answers faster than this don't water the garden: a card tapped through
  /// without thinking.
  static const quickestWatering = 1500;

  /// Whether rating [word] at [at] waters the garden. Under the garden's
  /// second rules a rating answered in under [quickestWatering] ms doesn't,
  /// nor does a new word beyond today's [newPerDay].
  bool _waters(FlashWord word, DateTime at, int? ms) {
    if (at.isBefore(gardenRulesSince)) return true;
    if (ms != null && ms < quickestWatering) return false;
    if (word.status != 'new') return true;
    final today = gardenDay(at);
    final newToday = rated
        .where(
          (r) =>
              r.before == 'new' &&
              r.event.tree != null &&
              gardenDay(r.event.at) == today,
        )
        .length;
    return newToday < newPerDay;
  }

  /// Cards whose memory lasts three weeks or more.
  int get wordsKnown => uniqueWords.values.where((w) {
    final level = levelOf(w, now());
    return level == MemoryLevel.known || level == MemoryLevel.mastered;
  }).length;

  /// New words offered each day; reviews are never capped.
  int newPerDay = 10;

  /// The daily review reminder, and its time as "HH:mm".
  bool reminderOn = false;
  String reminderTime = '20:00';

  void setReminder({bool? on, String? time}) {
    if (on != null) {
      reminderOn = on;
      _setting('reminderOn', on);
    }
    if (time != null) {
      reminderTime = time;
      _setting('reminderTime', time);
    }
    commit();
  }

  /// Journal entries by record id (`<language>@<yyyy-mm-dd>`), every
  /// language (docs/journal-plan.md).
  Map<String, JournalEntry> journal = {};

  /// The evening reminder to write, and its time as "HH:mm".
  bool journalReminderOn = false;
  String journalTime = '21:00';

  /// How many days of journal reminders are scheduled ahead. With the
  /// review reminders (30) and word notes (20) this stays under the 64
  /// notifications iOS keeps pending for an app.
  static const journalReminderDays = 7;

  void setJournalReminder({bool? on, String? time}) {
    if (on != null) {
      journalReminderOn = on;
      _setting('journalReminderOn', on);
    }
    if (time != null) {
      journalTime = time;
      _setting('journalTime', time);
    }
    commit();
  }

  /// The studied language's entries, newest day first.
  List<JournalEntry> get journalEntries =>
      journal.values.where((e) => e.language == language.code).toList()
        ..sort((a, b) => b.day.compareTo(a.day));

  /// How the journal in the studied language went over the last 30 days.
  JournalProgress get journalProgressNow =>
      journalProgress(journalEntries, today: now());

  /// The entry for [day] (`yyyy-mm-dd`, today by default) in the studied
  /// language, or null before anything is written.
  JournalEntry? journalFor([String? day]) =>
      journal[JournalEntry.recordId(language.code, day ?? dayKey(now()))];

  /// Days in a row up to today (or yesterday, before today's is written)
  /// with an entry in the studied language.
  int get journalStreak {
    final days = {
      for (final e in journal.values)
        if (e.language == language.code && e.text.trim().isNotEmpty) e.day,
    };
    var at = now();
    if (!days.contains(dayKey(at))) at = at.subtract(const Duration(days: 1));
    var n = 0;
    while (days.contains(dayKey(at))) {
      n++;
      at = DateTime(at.year, at.month, at.day - 1, 12);
    }
    return n;
  }

  /// Keeps [text] as the entry for [day] (today by default); its review
  /// stays, marked out of date once the text differs (`JournalEntry.edited`).
  /// An empty text on a day never reviewed removes the entry.
  void saveJournal(String text, {String? day}) {
    final d = day ?? dayKey(now());
    final id = JournalEntry.recordId(language.code, d);
    final before = journal[id];
    if (before?.text == text) return;
    if (text.trim().isEmpty && before?.review == null) {
      if (before == null) return;
      journal.remove(id);
      _put(RecordKind.journal, id, null);
      commit();
      return;
    }
    final entry =
        before?.copyWith(text: text, updatedAt: now()) ??
        JournalEntry(
          language: language.code,
          day: d,
          text: text,
          updatedAt: now(),
        );
    journal[id] = entry;
    _put(RecordKind.journal, id, entry.toJson());
    commit();
  }

  /// Asks AI to review the entry for [day] (today by default) as it is now
  /// written, and keeps the review with it. Throws [JournalReviewException].
  Future<JournalReview> reviewJournal({String? day}) async {
    final entry = journalFor(day);
    if (entry == null || entry.text.trim().isEmpty) {
      throw const JournalReviewException(JournalReviewError.length);
    }
    final text = entry.text;
    final review = await journalReviewer.review(
      idToken: await auth.idToken(),
      language: language,
      level: level,
      text: text,
    );
    // The learner may have typed on while waiting: the review is of [text].
    final current = journal[entry.id] ?? entry;
    final kept = current.reviewed(review, text);
    journal[entry.id] = kept;
    _put(RecordKind.journal, entry.id, kept.toJson());
    commit();
    return review;
  }

  /// When the coming journal reminders go off: [journalReminderDays] days
  /// at [journalTime], from today when that time is still ahead, skipping
  /// days already written.
  List<DateTime> get journalReminders {
    if (!journalReminderOn) return const [];
    final parts = journalTime.split(':');
    final hour = int.tryParse(parts.first) ?? 21;
    final minute = int.tryParse(parts.length > 1 ? parts[1] : '') ?? 0;
    final at = now();
    return [
          for (var i = 0; i < journalReminderDays + 1; i++)
            DateTime(at.year, at.month, at.day + i, hour, minute),
        ]
        .where(
          (t) =>
              t.isAfter(at) &&
              (journalFor(dayKey(t))?.text.trim().isEmpty ?? true),
        )
        .take(journalReminderDays)
        .toList();
  }

  /// Words on the lock screen through the day (`WordNotes`).
  bool wordNotesOn = false;

  void setWordNotes(bool on) {
    wordNotesOn = on;
    _setting('wordNotesOn', on);
    commit();
  }

  /// The word notes for the coming days: the learner's weakest studied
  /// words and a few new ones from their own decks, kept clear of the
  /// daily reminder.
  /// Word notes a day (`WordNotes.counts`).
  int wordNotesPerDay = WordNotes.perDay;

  void setWordNotesPerDay(int count) {
    wordNotesPerDay = count.clamp(1, WordNotes.counts.last);
    _setting('wordNotesPerDay', '$wordNotesPerDay');
    commit();
  }

  List<WordNote> get wordNotes {
    final parts = reminderTime.split(':');
    final others =
        (reminderOn ? 30 : 0) + (journalReminderOn ? journalReminderDays : 0);
    return planWordNotes(
      words: uniqueWords.values,
      now: now(),
      chosen: {
        for (final d in ownDecks)
          for (final w in d.words) wordKey(w.word),
      },
      upcoming: today.fresh,
      perDay: wordNotesPerDay,
      days: WordNotes.daysFor(wordNotesPerDay, others: others),
      reminder: reminderOn
          ? (
              hour: int.tryParse(parts.first) ?? 20,
              minute: int.tryParse(parts.last) ?? 0,
            )
          : null,
    );
  }

  /// Vocabulary sessions from the review log, newest first, for Ôn tập.
  List<WordSession> get wordSessionLog => wordSessions(reviewLog);

  /// What the learner did from [from] to [to], for Thống kê.
  ActivitySummary activityBetween(DateTime from, DateTime to) =>
      summarizeActivity(
        from: from,
        to: to,
        lessons: history,
        reviews: reviewLog,
        listening: listenLog.days,
        games: gameResults,
        focus: focusSessions,
      );

  /// Listening by video and day, newest first, for Ôn tập.
  List<ListenSession> get listenSessionLog =>
      listenSessions(listenLog, listening);

  /// The cards holding [words] ([wordKey]s), one per word, for studying a
  /// past session again.
  List<FlashWord> cardsFor(Iterable<String> words) {
    final cards = uniqueWords;
    return [for (final w in words) ?(cards[w] ?? wordById(w))];
  }

  /// The card a word note names, by id, from any deck.
  FlashWord? wordById(String id) =>
      allDecks.expand((d) => d.words).where((w) => w.id == id).firstOrNull;

  /// The next moment the reminder would fire, from now.
  DateTime get nextReminder {
    final parts = reminderTime.split(':');
    final n = now();
    var at = DateTime(
      n.year,
      n.month,
      n.day,
      int.tryParse(parts.first) ?? 20,
      int.tryParse(parts.last) ?? 0,
    );
    if (!at.isAfter(n)) {
      at = DateTime(at.year, at.month, at.day + 1, at.hour, at.minute);
    }
    return at;
  }

  /// Words already learned that will be due by [at].
  int dueBy(DateTime at) => dueWords(at).length;

  /// The learned words due by [at], most forgotten first: what FlowLetter
  /// offers to spell.
  List<FlashWord> dueWords(DateTime at) => [
    for (final w in uniqueWords.values)
      if (w.status != 'new' && w.due != null && !w.due!.isAfter(at)) w,
  ]..sort((a, b) => a.due!.compareTo(b.due!));

  /// FlowLetter solved [word]: a spelling review (Tốt, or Khó after a hint)
  /// when the word is learned and due; spelling it earlier is practice and
  /// leaves its schedule alone, and a new word waits for its first card.
  /// Returns whether a review was written.
  bool spelled(FlashWord word, {required bool hinted, int? ms}) {
    final live = uniqueWords[wordKey(word.word)];
    if (live == null || live.status == 'new' || !live.isDue(now())) {
      return false;
    }
    rate(
      live,
      hinted ? 1 : 2,
      mode: 'spelling',
      skill: 'form',
      source: 'flowLetter',
      ms: ms,
      hints: hinted ? 1 : 0,
    );
    return true;
  }

  /// Words for a recall review: the learned words due now, most forgotten
  /// first; with none due, the learned words coming due soonest, as
  /// practice. At most [count].
  List<FlashWord> recallWords({int count = legSize}) {
    final at = now();
    final due = dueWords(at);
    if (due.isNotEmpty) return due.take(count).toList();
    return ([
      for (final w in uniqueWords.values)
        if (w.status != 'new' && w.due != null) w,
    ]..sort((a, b) => a.due!.compareTo(b.due!))).take(count).toList();
  }

  /// A recall answer on [word] (its meaning shown, the word typed): a
  /// learned word that is due gets a review rated by [recallRating]; any
  /// other was practice and leaves its schedule alone. Returns whether a
  /// review was written.
  bool recalled(
    FlashWord word, {
    required bool correct,
    int hints = 0,
    int? ms,
  }) {
    final live = uniqueWords[wordKey(word.word)];
    if (live == null || live.status == 'new' || !live.isDue(now())) {
      return false;
    }
    rate(
      live,
      recallRating(correct: correct, hints: hints),
      mode: 'typing',
      skill: 'recall',
      source: 'recall',
      ms: ms,
      hints: hints,
    );
    return true;
  }

  /// Questions for a "Chọn từ" round (docs/choice-game-plan.md) from
  /// [words], at most [count], one a word. The other answers come from the
  /// dictionary: words of the same part of speech and about as common, none
  /// meaning the same; without the pack, from hifive's words and [words].
  /// A word without three such answers is left out.
  Future<List<ChoiceQuestion>> choiceQuestions(
    List<FlashWord> words, {
    int count = choiceRound,
    Random? random,
  }) async {
    final rnd = random ?? Random();
    final pool = [
      for (final w in words)
        if (choicePrompt(w).isNotEmpty && w.word.trim().isNotEmpty) w,
    ]..shuffle(rnd);
    final own = [for (final w in pool) DictEntry.fromCard(w)];
    final out = <ChoiceQuestion>[];
    final seen = <String>{};
    for (final w in pool) {
      if (out.length == count) break;
      if (!seen.add(wordKey(w.word))) continue;
      final candidates = <DictEntry>[];
      try {
        final pack = _pack;
        if (pack != null) {
          final rank = (await pack.entries(dictKey(w.word)))
              .where((e) => e.partOfSpeech == w.partOfSpeech)
              .firstOrNull
              ?.rank;
          candidates.addAll(await pack.similar(w.partOfSpeech, rank: rank));
        }
      } on Object {
        // An unreadable pack: hifive's own words instead.
      }
      candidates
        ..addAll(own.where((e) => e.partOfSpeech == w.partOfSpeech))
        ..addAll(await _curated.similar(w.partOfSpeech))
        ..addAll(own);
      final others = pickDistractors(w, candidates, random: rnd);
      if (others.length == 3) {
        out.add(choiceQuestion(w, others, random: rnd));
      }
    }
    return out;
  }

  /// About [count] words on [topic] from the dictionary for the learner's
  /// level, as cards that belong to no deck: a "Chọn từ" round on a topic.
  Future<List<FlashWord>> topicWords(String topic, {int count = 20}) async {
    final pack = _pack;
    if (pack == null) return const [];
    try {
      final picked = pickTopicWords(
        await pack.onTopic(topic),
        level: level,
        count: count,
      );
      return [
        for (final (entry, sense) in picked)
          entry.toCard(id: newId(), picked: [sense], american: americanVoice),
      ];
    } on Object {
      return const [];
    }
  }

  /// A "Chọn từ" answer on [word]: like a spelling in FlowLetter, a learned
  /// word that is due gets a review (skill `recall`: the meaning shown, the
  /// word chosen), rated by [choiceRating]; any other word was practice.
  /// Returns whether a review was written.
  bool choseWord(
    FlashWord word, {
    required bool correct,
    required int ms,
    bool hinted = false,
  }) {
    final live = uniqueWords[wordKey(word.word)];
    if (live == null || live.status == 'new' || !live.isDue(now())) {
      return false;
    }
    rate(
      live,
      choiceRating(correct: correct, ms: ms, hinted: hinted),
      mode: 'choice',
      skill: 'recall',
      source: 'choiceGame',
      ms: ms,
      hints: hinted ? 1 : 0,
    );
    return true;
  }

  /// Puts [card], a word missed in a game, in saved words unless a deck
  /// already holds it. Returns whether it was added.
  bool saveMissed(FlashWord card) {
    if (deckWith(card.word) != null) return false;
    addWords(_savedDeck(), [card]);
    return true;
  }

  /// The best "Chọn từ" score.
  int get choiceBest => gameResults
      .where((g) => g.game == 'choice')
      .fold(0, (b, g) => max(b, g.score));

  /// The levels "Nghe – Chép" offers lessons at: the studied language's
  /// word-list levels.
  List<String> get dictationLevels => language == Language.korean
      ? const ['beginner', 'intermediate', 'advanced']
      : const ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

  /// The learner's level among [dictationLevels] (CEFR A1–A2 is Korean's
  /// beginner, B1–B2 intermediate, C1–C2 advanced).
  String get dictationLevel {
    const cefr = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];
    final at = cefr.indexOf(level).clamp(0, 5);
    return language == Language.korean ? dictationLevels[at ~/ 2] : cefr[at];
  }

  /// A "Nghe – Chép" lesson of up to [count] sentences: dictionary examples
  /// with their Vietnamese meaning at [level] or on [topic], of 4 to 16
  /// words; with neither, the examples of the learner's own words (in
  /// their own decks, or started anywhere).
  Future<List<DictationSentence>> dictationLesson({
    String? level,
    String? topic,
    int count = 10,
  }) async {
    bool fits(String text) {
      final n = dictationWords(text).length;
      return n >= 4 && n <= 16;
    }

    final out = <DictationSentence>[];
    final seen = <String>{};
    if (level == null && topic == null) {
      // The learner's words: those in their own decks, and any started.
      final own = {
        for (final d in ownDecks)
          for (final w in d.words) wordKey(w.word),
      };
      final cards = [
        for (final w in uniqueWords.values)
          if (own.contains(wordKey(w.word)) || w.status != 'new') w,
      ]..shuffle();
      for (final w in cards) {
        if (fits(w.example) && seen.add(w.example)) {
          out.add(DictationSentence(w.example, word: w.word));
          if (out.length == count) break;
        }
      }
      return out;
    }
    try {
      final found = await _pack?.withExamples(
        level: level,
        topic: topic,
        limit: count * 6,
      );
      for (final e in found ?? const <DictEntry>[]) {
        if (fits(e.example) && seen.add(e.example)) {
          out.add(
            DictationSentence(
              e.example,
              meaning: e.exampleMeaning,
              word: e.word,
            ),
          );
          if (out.length == count) break;
        }
      }
    } on Object {
      // An unreadable pack: no lesson.
    }
    return out;
  }

  /// [seconds] spent on a "Nghe – Chép" sentence: listening time for the
  /// day's goal, the streak and the study buddy.
  void dictated(int seconds) {
    if (seconds <= 0) return;
    listened(dictationVideo, position: 0, heard: seconds);
  }

  // Recorded lessons (docs/dictation-plan.md): the text pack is on the
  // device; a lesson's audio is downloaded when it is opened.

  /// The open recorded pack, its opening (shared by callers that ask
  /// meanwhile), and its language.
  RecordedIndex? _recorded;
  Future<RecordedIndex?>? _recordedOpening;
  String? _recordedLang;

  /// Whether a recorded pack is downloading.
  bool recordedDownloading = false;

  Future<RecordedIndex?> _recordedIndex() {
    final lang = language.code;
    if (_recordedLang != lang || _recordedOpening == null) {
      _recorded?.close();
      _recorded = null;
      _recordedLang = lang;
      _recordedOpening = () async {
        try {
          return _recorded = await recordedStore?.open(lang);
        } on Object {
          // Unreadable: downloaded again.
          return null;
        }
      }();
    }
    return _recordedOpening!;
  }

  /// Downloads a newer recorded pack for the studied language about once a
  /// day, or when none is installed. Offline or failing, it keeps the
  /// installed one.
  Future<void> refreshRecorded({bool force = false}) =>
      _recordedRefresh ??= _refreshRecorded(force: force)
          .whenComplete(() => _recordedRefresh = null);
  Future<void>? _recordedRefresh;

  Future<void> _refreshRecorded({required bool force}) async {
    final packs = recordedPacks, local = recordedStore;
    if (packs == null || local == null) return;
    final lang = language.code;
    try {
      final installed = await _recordedIndex();
      final checked = DateTime.tryParse(
        await store.meta('dictationChecked:$lang') ?? '',
      );
      if (!force &&
          installed != null &&
          checked != null &&
          now().difference(checked) < dictionaryCheckEvery) {
        return;
      }
      final latest = await packs.latest(lang);
      if (latest == null) return;
      await store.setMeta('dictationChecked:$lang', now().toIso8601String());
      if (installed?.version == latest.version) return;
      recordedDownloading = true;
      notifyListeners();
      final bytes = await packs.download(latest);
      _recorded?.close();
      _recorded = null;
      _recordedOpening = null;
      await local.install(latest, bytes);
    } on Object {
      // Offline or a bad download: the installed pack, if any, stays.
    } finally {
      if (recordedDownloading) {
        recordedDownloading = false;
        if (!_disposed) notifyListeners();
      }
    }
  }

  /// The studied language's recorded courses, easiest first; empty when
  /// its pack isn't on the device.
  Future<List<RecordedCourse>> recordedCourses() async {
    try {
      return await (await _recordedIndex())?.courses() ?? const [];
    } on Object {
      return const [];
    }
  }

  /// The lessons of [course], in order.
  Future<List<RecordedLesson>> recordedLessons(int course) async =>
      await (await _recordedIndex())?.lessons(course) ?? const [];

  /// Recorded lesson [id] of the studied language's pack, if there.
  Future<RecordedLesson?> recordedLesson(int id) async {
    try {
      return await (await _recordedIndex())?.lesson(id);
    } on Object {
      return null;
    }
  }

  /// The sentences of [lesson], timed in its audio.
  Future<List<DictationSentence>> recordedSentences(int lesson) async =>
      await (await _recordedIndex())?.sentences(lesson) ?? const [];

  /// File names of the lesson audio on the device.
  Future<Set<String>> recordedDownloaded() async =>
      await recordedStore?.downloaded() ?? const {};

  /// [lesson]'s audio file: the device's, or downloaded now, signed in;
  /// [progress] hears the share received. Throws offline or signed out.
  Future<String> recordedAudio(
    RecordedLesson lesson, {
    void Function(double)? progress,
  }) async {
    final local = recordedStore;
    if (local == null) throw StateError('no recorded store');
    final kept = await local.audioFile(lesson);
    if (kept != null) return kept;
    final packs = recordedPacks;
    final token = packs == null ? null : await auth.idToken();
    if (packs == null || token == null) throw StateError('offline');
    final bytes = await packs.audio(lesson, idToken: token, progress: progress);
    return local.saveAudio(lesson, bytes);
  }

  /// Bytes of lesson audio on the device.
  Future<int> recordedAudioBytes() async =>
      await recordedStore?.audioBytes() ?? 0;

  /// Deletes the lesson audio on the device; lessons download it again.
  Future<void> clearRecordedAudio() async {
    await clips.stop();
    await recordedStore?.clearAudio();
    notifyListeners();
  }

  String get _recordedProgressKey => 'dictationProgress:${language.code}';

  /// How far the learner got in each recorded lesson on this device, by
  /// lesson id.
  Future<Map<int, RecordedProgress>> recordedProgress() async {
    try {
      final raw = await store.meta(_recordedProgressKey);
      if (raw == null) return {};
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in map.entries)
          ?int.tryParse(e.key): RecordedProgress.fromJson(e.value),
      };
    } on Object {
      return {};
    }
  }

  /// The recorded lesson last left halfway on this device, with how far
  /// it got; null when there is none or it was finished.
  Future<(RecordedLesson, RecordedProgress)?> recordedLast() async {
    try {
      final id = int.tryParse(
        await store.meta('dictationLast:${language.code}') ?? '',
      );
      if (id == null) return null;
      final progress = (await recordedProgress())[id];
      if (progress == null || progress.next == 0) return null;
      final lesson = await (await _recordedIndex())?.lesson(id);
      return lesson == null ? null : (lesson, progress);
    } on Object {
      return null;
    }
  }

  /// Counts saves of recorded progress, so what shows it reads it again.
  int recordedSaves = 0;

  /// Keeps [progress] for [lesson]; a finished lesson keeps its best score.
  /// The lesson becomes the one "Học tiếp" offers.
  Future<void> saveRecordedProgress(
    int lesson,
    RecordedProgress progress,
  ) async {
    final all = await recordedProgress();
    final old = all[lesson];
    final best = [
      ?old?.best,
      ?progress.best,
    ].fold<int?>(null, (a, b) => a == null || b > a ? b : a);
    all[lesson] = RecordedProgress(next: progress.next, best: best);
    try {
      await store.setMeta('dictationLast:${language.code}', '$lesson');
      await store.setMeta(
        _recordedProgressKey,
        jsonEncode({for (final e in all.entries) '${e.key}': e.value.toJson()}),
      );
    } on Object {
      // Progress is a convenience: the lesson still works without it.
    }
    recordedSaves++;
    if (!_disposed) notifyListeners();
  }

  /// The listening page's tab: 0 listening to sources, 1 "Nghe – Chép".
  /// Kept on the device, so the page opens where the learner was.
  int listenTab = 0;

  void setListenTab(int tab) {
    if (tab == listenTab) return;
    listenTab = tab;
    notifyListeners();
    unawaited(_keepListenTab(tab));
  }

  Future<void> _keepListenTab(int tab) async {
    try {
      await store.setMeta('listenTab', '$tab');
    } on Object {
      // A convenience: the page opens on the first tab.
    }
  }

  /// Plays recorded [sentence] from [file], slower when [slow].
  Future<void> playSentence(
    String file,
    DictationSentence sentence, {
    bool slow = false,
  }) => clips.play(
    file,
    start: Duration(milliseconds: sentence.start ?? 0),
    end: Duration(milliseconds: sentence.end ?? 0),
    speed: slow ? .75 : 1,
  );

  /// Stops a recorded sentence playing.
  Future<void> stopSentence() => clips.stop();

  // Speaking (docs/learning-methods-plan.md): takes are recorded and
  // recognised on the phone; only their scores are stored and synced.

  /// Scored speaking takes, oldest first, in every language.
  List<SpokenAttempt> spoken = [];

  /// Whether the phone may record and recognise the study language; with
  /// [ask], asks first for what was never asked.
  Future<SpeechAccess> speechAccess({bool ask = false}) {
    final locale = language.speechLocale;
    return ask ? speech.ask(locale) : speech.access(locale);
  }

  /// Starts recording the learner in the study language. Throws
  /// [SpeechException].
  Future<void> startSpeaking({bool echoCancel = false}) =>
      speech.start(locale: language.speechLocale, echoCancel: echoCancel);

  /// Plays the learner's [take] from the start.
  Future<void> playTake(SpeechTake take) async {
    final file = take.file;
    if (file == null) return;
    await clips.play(file, start: Duration.zero, end: take.length);
  }

  /// Keeps [check], a take of [text] from [source] ([SpeechSource]), as a
  /// `speech` record: its score and the words missed or misheard.
  SpokenAttempt saveSpoken({
    required String source,
    required String text,
    required DictationCheck check,
    Duration length = Duration.zero,
    SpeakingPace? pace,
  }) {
    final attempt = SpokenAttempt(
      id: newId(),
      at: now(),
      source: source,
      language: language.code,
      text: text,
      score: check.accuracy,
      missed: [
        for (final w in check.words)
          if (w.mark != DictationMark.right) w.said,
      ],
      seconds: length.inSeconds,
      pace: pace?.speed,
      lagMs: pace?.lag?.inMilliseconds,
    );
    spoken = [...spoken, attempt];
    _put(RecordKind.speech, attempt.id, attempt.toJson());
    commit();
    return attempt;
  }

  /// Keeps a finished 4-3-2 round on [topic] as a `speech` record: its
  /// words a minute, pauses and fillers, never the audio or transcript.
  SpokenAttempt saveTalkRound(String topic, RoundStats stats) {
    final attempt = SpokenAttempt(
      id: newId(),
      at: now(),
      source: SpeechSource.talk,
      language: language.code,
      text: topic,
      score: 0,
      seconds: stats.length.inSeconds,
      round: stats.round,
      wpm: stats.wordsPerMinute,
      pauses: stats.pauses,
      fillers: stats.fillers,
    );
    spoken = [...spoken, attempt];
    _put(RecordKind.speech, attempt.id, attempt.toJson());
    commit();
    return attempt;
  }

  // SQ3R reading (docs/learning-methods-plan.md, step 5).

  /// Texts read, by record id (`<language>:<lesson>`), in every language.
  Map<String, ReadingRecord> readings = {};

  /// The study language's prose courses from the recorded pack.
  Future<List<RecordedCourse>> readingCourseList() async => [
    for (final c in await recordedCourses())
      if (readingCourses.contains(c.slug)) c,
  ];

  /// The study language's texts due for review, most overdue first.
  List<ReadingRecord> get readingsDue {
    final at = now();
    return [
      for (final r in readings.values)
        if (r.language == language.code && r.dueBy(at)) r,
    ]..sort((a, b) => a.dueOn!.compareTo(b.dueOn!));
  }

  /// The record of [lesson] in the study language, if it was read.
  ReadingRecord? readingOf(int lesson) =>
      readings[ReadingRecord.idFor(language.code, lesson)];

  /// The AI's verdict on [summary], recited from memory of [text]. Throws
  /// [RecallCheckException].
  Future<ReadingRecall> checkRecall({
    required String title,
    required String text,
    required List<String> questions,
    required String summary,
  }) async => recallChecker.check(
    idToken: await auth.idToken(),
    language: language,
    level: level,
    title: title,
    text: text,
    questions: questions,
    summary: summary.trim(),
  );

  /// Sentences translated this run, by language and text, so asking again
  /// spends nothing.
  final _translations = <String, String>{};

  /// [text], in the study language, in Vietnamese: by the phone when it
  /// can, otherwise by the Worker's AI, which needs an account and has a
  /// daily allowance. Throws [TranslateException].
  Future<String> translateSentence(String text) async {
    final sentence = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (sentence.isEmpty) {
      throw const TranslateException(TranslateError.unavailable);
    }
    final key = '${language.code}\u0000$sentence';
    if (_translations[key] case final done?) return done;
    final out =
        await deviceTranslation.translate(sentence, from: language.code) ??
        await sentenceTranslator.translate(
          idToken: await auth.idToken(),
          language: language,
          text: sentence,
        );
    return _translations[key] = out;
  }

  /// Keeps a recital of [lesson] (with its [coverage] when the AI checked
  /// it), which schedules its next review.
  ReadingRecord recited(RecordedLesson lesson, {int? coverage}) {
    final id = ReadingRecord.idFor(language.code, lesson.id);
    final before =
        readings[id] ??
        ReadingRecord(
          language: language.code,
          lesson: lesson.id,
          title: lesson.title,
          level: lesson.level,
        );
    final record = before.visited(ReadingVisit(now(), coverage));
    readings[id] = record;
    _put(RecordKind.reading, id, record.toJson());
    commit();
    return record;
  }

  // Sentence combining (docs/learning-methods-plan.md, step 4).

  /// Sets done, by set id: the best score and when last done.
  Map<String, CombineResult> combined = {};

  /// Checks [answer] to [set]: a model answer is right on the phone;
  /// anything else goes to the AI, and without it (offline, or no checks
  /// left) comes back [CombineCheck.offline] with only the model answers to
  /// compare. Throws [CombineCheckException] only when the day's checks
  /// are used up, which the learner should be told. A scored check keeps
  /// the set's best.
  Future<CombineCheck> checkCombined(CombineSet set, String answer) async {
    CombineCheck check;
    if (matchesModel(set, answer)) {
      check = CombineCheck.model(answer.trim());
    } else {
      try {
        check = await sentenceChecker.check(
          idToken: await auth.idToken(),
          language: language,
          level: level,
          set: set,
          answer: answer.trim(),
        );
      } on CombineCheckException catch (e) {
        if (e.error == CombineCheckError.dailyLimit) rethrow;
        check = const CombineCheck.offline();
      }
    }
    final score = check.score;
    if (score != null) {
      final before = combined[set.id]?.best ?? 0;
      final result = CombineResult(score > before ? score : before, now());
      combined[set.id] = result;
      _put(RecordKind.combine, set.id, result.toJson());
      commit();
    }
    return check;
  }

  /// The AI's feedback on a talk on [topic]. Throws
  /// [SpeakingFeedbackException].
  Future<SpeakingFeedback> talkFeedback(
    String topic,
    List<RoundStats> rounds,
  ) async => speakingCoach.feedback(
    idToken: await auth.idToken(),
    language: language,
    level: level,
    topic: topic,
    rounds: rounds,
  );

  /// The study buddy's view of today (`coachDay`): what is done and what
  /// to suggest next.
  CoachDay get coach => coachDay(coachInput);

  /// What the buddy knows of today, also shown as it "analyses" the day.
  CoachInput get coachInput {
    final n = now(), day = dayKey(n);
    final plan = today;
    final entry = journalFor(day);
    return CoachInput(
      now: n,
      due: plan.due.length,
      fresh: plan.fresh.length,
      reviewed: rated.any((r) => dayKey(r.event.at) == day),
      listened: listenLog.studyDays.contains(day),
      journalWritten: entry != null && entry.text.trim().isNotEmpty,
      journalChecked: entry?.review != null,
      streak: streak,
      studiedToday: studyDays.contains(day),
    );
  }

  /// Today's reviews and new words. Saved words come first, then the
  /// learner's own decks, then hifive's.
  TodayPlan get today {
    final builtIn = {for (final d in _allBuiltIn) d.id};
    final ordered = [
      ...decks.where((d) => d.id == savedId),
      ...decks.where((d) => d.id != savedId && !builtIn.contains(d.id)),
      ...decks.where((d) => builtIn.contains(d.id)),
    ];
    return planToday(
      words: uniqueWords,
      decks: ordered,
      now: now(),
      perDay: newPerDay,
    );
  }

  void setNewPerDay(int count) {
    newPerDay = count.clamp(0, 50);
    _setting('newPerDay', '$newPerDay');
    commit();
  }

  /// One card per word: cards holding the same word share one memory.
  Map<String, FlashWord> get uniqueWords => {
    for (final w in decks.expand((d) => d.words)) wordKey(w.word): w,
  };

  GardenStats get gardenStats => GardenStats.from(
    counted: countedStudyCredits,
    sessions: focusSessions,
    reviews: studyCredits.length,
    wordsKnown: wordsKnown,
    streak: streak,
    now: now(),
  );

  /// Trees planted from [from] (inclusive) to [to] (exclusive).
  List<Plant> plants(DateTime from, DateTime to) =>
      plantsBetween(countedStudyCredits, focusSessions, from, to, now: now());

  /// The garden's weather now: rain just after watering, then clearing,
  /// clouds while [cloudyAt] or more words wait, sun otherwise.
  GardenWeather get weather => gardenWeather(
    overdue: dueBy(now()),
    lastWater: countedStudyCredits.lastOrNull?.at,
    now: now(),
  );

  /// This week's quests.
  WeekQuests get weekQuests {
    final n = now();
    return questsFor(
      DateTime(n.year, n.month, n.day - n.weekday + 1),
      countedStudyCredits,
      focusSessions,
    );
  }

  /// Decorations earned so far, one per week whose quests were all done.
  List<String> get earnedDecorations => decorations
      .take(questWeeks(countedStudyCredits, focusSessions, now()))
      .toList();

  /// Chooses the species of the next study tree; ignored while locked.
  void setStudySpecies(String id) {
    if (!gardenStats.unlocks(speciesById(id)) || speciesById(id).id != id) {
      return;
    }
    studySpecies = id;
    _setting('studySpecies', id);
    commit();
  }

  List<FocusTag> get focusTags => [...builtInTags, ...customTags];

  /// The tag with [id]; a deleted tag reads as "other".
  FocusTag tagById(String id) =>
      focusTags.firstWhere((t) => t.id == id, orElse: () => builtInTags.last);

  void setFocusTag(String id) {
    focusTag = id;
    _setting('focusTag', id);
    commit();
  }

  /// Adds a tag named [name] and returns its id.
  String addTag(String name, int color) {
    final tag = FocusTag(newId(), name: name.trim(), color: color);
    _saveTags([...customTags, tag]);
    return tag.id;
  }

  void editTag(String id, String name, int color) => _saveTags([
    for (final t in customTags)
      t.id == id ? FocusTag(id, name: name.trim(), color: color) : t,
  ]);

  /// Removes a tag the learner made. Its sessions keep their time and show
  /// as "other".
  void deleteTag(String id) {
    _saveTags([
      for (final t in customTags)
        if (t.id != id) t,
    ]);
    if (focusTag == id) setFocusTag(defaultTag);
  }

  void _saveTags(List<FocusTag> tags) {
    customTags = List.unmodifiable(tags);
    _setting('focusTags', [for (final t in tags) t.toJson()]);
    commit();
  }

  /// Minutes of finished focus by tag in [from] to [to], largest first.
  List<(FocusTag, int)> focusByTag(DateTime from, DateTime to) {
    final minutes = <String, int>{};
    for (final s in focusSessions) {
      if (s.outcome != FocusOutcome.done) continue;
      if (s.end.isBefore(from) || !s.end.isBefore(to)) continue;
      final id = tagById(s.tag).id;
      minutes[id] = (minutes[id] ?? 0) + s.minutes;
    }
    return [for (final e in minutes.entries) (tagById(e.key), e.value)]
      ..sort((a, b) => b.$2.compareTo(a.$2));
  }

  /// Records listening to [video]: where playback stands, the seconds
  /// [heard] since the last call, and whether it reached the end.
  void listened(
    String video, {
    required int position,
    int heard = 0,
    bool done = false,
  }) {
    final at = now();
    final day = dayKey(at);
    final before = listenLog.day(video, day);
    final entry = ListenDay(
      video: video,
      day: day,
      position: position,
      heard: (before?.heard ?? 0) + heard,
      done: done || (before?.done ?? false),
      at: at,
    );
    listenLog.put(entry);
    _put(RecordKind.listen, entry.id, entry.toJson());
    commit();
  }

  /// Seconds of listening today.
  int get listenedToday => listenLog.heardOn(dayKey(now()));

  /// What to play next: the episode played last, from where it stopped, or
  /// the one after it once it was heard to the end. Null before any
  /// listening, or when the last source has no episode left.
  ({ListeningSource source, int index, int position})? get listenNext {
    final progress = listenLog.progress;
    ({ListeningSource source, int index, ListenProgress p})? last;
    for (final s in listening) {
      for (final (i, e) in s.episodes.indexed) {
        final p = progress[e.id];
        if (p != null && (last == null || !p.at.isBefore(last.p.at))) {
          last = (source: s, index: i, p: p);
        }
      }
    }
    if (last == null) return null;
    if (!last.p.done) {
      return (
        source: last.source,
        index: last.index,
        position: last.p.position,
      );
    }
    final next = last.index + 1;
    return next < last.source.episodes.length
        ? (source: last.source, index: next, position: 0)
        : null;
  }

  /// Saves a focus session when it ends, or again when its tree blooms.
  void recordFocus(FocusSession session) {
    final i = focusSessions.indexWhere((s) => s.id == session.id);
    if (i >= 0) {
      focusSessions[i] = session;
    } else {
      focusSessions.add(session);
    }
    _put(RecordKind.focus, session.id, session.toJson());
    commit();
  }

  /// The saved words deck, made (and queued) the first time it is needed.
  Deck _savedDeck() {
    final saved = decks.where((d) => d.id == savedId).firstOrNull;
    if (saved != null) return saved;
    final deck = Deck(
      id: savedId,
      title: 'Từ đã lưu',
      description: 'Từ vựng của riêng bạn',
      language: language.code,
      words: [],
    );
    allDecks.add(deck);
    _put(RecordKind.deck, deck.id, deckData(deck, now()));
    return deck;
  }

  /// The saved words deck, made the first time it is asked for.
  Deck savedDeck() {
    final had = decks.any((d) => d.id == savedId);
    final deck = _savedDeck();
    if (!had) commit();
    return deck;
  }

  void saveWord(String word, String meaning) {
    final deck = _savedDeck();
    if (!deck.words.any((w) => wordKey(w.word) == wordKey(word))) {
      final card = FlashWord(
        id: savedWordId(word),
        word: word,
        meaning: meaning,
      );
      _carryMemory([card]);
      deck.words.add(card);
      _put(RecordKind.word, card.id, wordData(card, deck.id, now()));
      commit();
    }
  }

  /// Sets the interface language: a code from `appLanguages`, or empty to
  /// follow the device.
  void setAppLanguage(String code) {
    appLanguage = code;
    _setting('appLanguage', code);
    commit();
  }

  void setVoice(String value) {
    voice = value;
    _setting('voice', value);
    commit();
  }

  void setName(String value) {
    name = value;
    _setting('name', value);
    commit();
  }

  /// The profile picture: a garden species id, or empty for the plain
  /// silhouette. Synced like the name.
  String avatar = '';

  /// Sets the profile picture to [speciesId] (empty for none). Only a
  /// species the garden has unlocked can be chosen.
  bool setAvatar(String speciesId) {
    if (speciesId.isNotEmpty && !gardenStats.unlocks(speciesById(speciesId))) {
      return false;
    }
    avatar = speciesId;
    _setting('avatar', speciesId);
    commit();
    return true;
  }

  void setLanguage(Language value) {
    language = value;
    _setting('language', value.code);
    commit();
    _followLanguage();
  }

  /// Speaks [text] in the study language's voice.
  Future<void> speak(String text, {double rate = FeedbackService.normalRate}) =>
      feedback.speak(text, locale: language.speechLocale, rate: rate);

  void setLevel(String value) {
    level = value;
    _setting('level', value);
    commit();
  }

  void setAppearance(String value) {
    appearance = value;
    _setting('appearance', value);
    commit();
  }

  void setInputColor(String value) {
    inputColor = value;
    _setting('inputColor', value);
    commit();
  }

  void setDifficulty(String value) {
    difficulty = value;
    _setting('difficulty', value);
    commit();
  }

  /// Conversation settings from the topic screen's popover.
  ChatSettings get chatSettings =>
      ChatSettings(freeChat: chatFree, tone: chatTone);

  void setChatFree(bool value) {
    chatFree = value;
    _setting('chatFree', value);
    commit();
  }

  void setChatTone(String value) {
    chatTone = value;
    _setting('chatTone', value);
    commit();
  }

  void dismissChatTip() {
    if (chatTipSeen) return;
    chatTipSeen = true;
    _setting('chatTipSeen', true);
    commit();
  }

  void setShowHints(bool value) {
    showHints = value;
    _setting('showHints', value);
    commit();
  }

  void setSound(bool value) {
    sound = value;
    _device('sound', value);
    commit();
  }

  void setHaptic(bool value) {
    haptic = value;
    _device('haptic', value);
    commit();
  }

  void _saveModeOrder() =>
      _setting('modeOrder', [for (final m in modeOrder) m.index]);

  void resetModeOrder() {
    modeOrder = StudyMode.values.toList();
    _saveModeOrder();
    commit();
  }

  void moveMode(int from, int to) {
    final mode = modeOrder.removeAt(from);
    modeOrder.insert(to, mode);
    _saveModeOrder();
    commit();
  }

  /// Shares [deck] by link: publishes a snapshot of its words (never the
  /// learner's progress) and returns its code. Sharing it again keeps the
  /// code and updates the words. [public] lists it in Explore under the
  /// learner's name; left out, it stays as it was. Throws [ShareException].
  Future<String> shareDeck(Deck deck, {bool? public}) async {
    final repo = shares;
    final token = await auth.idToken();
    if (repo == null || token == null) {
      throw const ShareException(ShareError.unauthorized);
    }
    final listed = public ?? publicDecks.contains(deck.id);
    final code = await repo.publish(
      token,
      deck.id,
      SharedDeck.of(deck, deck.language),
      public: listed,
      author: name.trim(),
    );
    sharedDecks[deck.id] = code;
    listed ? publicDecks.add(deck.id) : publicDecks.remove(deck.id);
    _put(RecordKind.share, deck.id, {'code': code, 'public': listed});
    commit();
    return code;
  }

  void acceptCommunityRules() {
    communityRules = true;
    _setting('communityRules', true);
    commit();
  }

  /// A page of public decks in the study language. Signed in, decks the
  /// learner reported or whose owners they blocked are left out.
  Future<ExplorePage> explore({
    ExploreSort sort = ExploreSort.popular,
    String query = '',
    int offset = 0,
  }) async {
    final repo = shares;
    if (repo == null) throw const ShareException(ShareError.unavailable);
    return repo.explore(
      language: language.code,
      sort: sort,
      query: query,
      offset: offset,
      idToken: await auth.idToken(),
    );
  }

  /// Copies the public deck [shared] into the learner's decks and counts
  /// the add for its owner, without waiting for the server.
  Deck addPublicDeck(SharedDeck shared) {
    final deck = addSharedDeck(shared);
    final repo = shares;
    if (repo != null && shared.code.isNotEmpty) {
      unawaited(
        () async {
          final token = await auth.idToken();
          if (token != null) await repo.countAdd(token, shared.code);
        }().catchError((Object _) {}),
      );
    }
    return deck;
  }

  Future<String> _token() async =>
      await auth.idToken() ??
      (throw const ShareException(ShareError.unauthorized));

  /// Reports the public deck [code]; it leaves the learner's Explore.
  Future<void> reportDeck(String code, ReportReason reason) async {
    final repo = shares;
    if (repo == null) throw const ShareException(ShareError.unavailable);
    await repo.report(await _token(), code, reason);
  }

  /// Blocks the owner of [code]; their decks leave the learner's Explore.
  Future<void> blockOwnerOf(String code) async {
    final repo = shares;
    if (repo == null) throw const ShareException(ShareError.unavailable);
    await repo.blockOwner(await _token(), code);
  }

  // ---- Leaderboards (docs/leaderboard-plan.md) ----

  LeaderboardRepository _boards() =>
      leaderboards ?? (throw const ShareException(ShareError.unavailable));

  /// The app-wide [board] for this [period].
  Future<Leaderboard> leaderboard(
    LeaderBoard board,
    LeaderPeriod period,
  ) async =>
      _boards().board(await _token(), board, leaderPeriodKey(period, now()));

  /// Circle [id]'s [board] for this [period].
  Future<Leaderboard> circleLeaderboard(
    String id,
    LeaderBoard board,
    LeaderPeriod period,
  ) async => _boards().circleBoard(
    await _token(),
    id,
    board,
    leaderPeriodKey(period, now()),
  );

  /// Puts the learner on the app-wide boards by their name, or takes them
  /// off. The server is told first, so the switch shows what it holds.
  Future<void> setLeaderboardJoined(bool on) async {
    await _boards().setJoined(await _token(), on, [
      for (final p in LeaderPeriod.values) leaderPeriodKey(p, now()),
    ]);
    leaderboardJoined = on;
    _setting('leaderboardJoined', on);
    commit();
  }

  /// This week's or month's own totals as this device counts them: seconds
  /// studying and minutes of focus, shown while the board loads or offline.
  ({int study, int focus}) myTotals(LeaderPeriod period) {
    final n = now();
    final from = period == LeaderPeriod.week
        ? DateTime(n.year, n.month, n.day - (n.weekday - 1))
        : DateTime(n.year, n.month);
    final to = period == LeaderPeriod.week
        ? from.add(const Duration(days: 7))
        : DateTime(n.year, n.month + 1);
    final a = activityBetween(from, to);
    return (study: a.seconds, focus: a.focusMinutes);
  }

  CircleRepository _circles() =>
      circles ?? (throw const ShareException(ShareError.unavailable));

  /// The study groups and classes the learner is in.
  Future<List<Circle>> myCircles() async => _circles().mine(await _token());

  Future<Circle> createCircle(
    CircleKind kind,
    String name, {
    int goal = 3,
  }) async => _circles().create(
    await _token(),
    kind: kind,
    name: name.trim(),
    goal: goal,
  );

  /// Joins the group or class with [code], typed or pasted.
  Future<Circle> joinCircle(String code) async {
    final clean = code.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
    return _circles().join(await _token(), clean);
  }

  /// Decks teachers set in the learner's classes that they haven't opened
  /// yet and haven't finished, soonest due first; Home announces them.
  List<({Circle circle, Assignment assignment})> newAssignments = const [];

  /// Assignments the learner has seen, kept on this device only.
  Set<String>? _seenAssignments;
  DateTime? _assignmentsCheckedAt;
  static const _seenAssignmentsKey = 'seenAssignments';
  static const assignmentsCheckEvery = Duration(minutes: 30);

  Future<Set<String>> _seen() async {
    if (_seenAssignments case final seen?) return seen;
    final raw = await store.meta(_seenAssignmentsKey);
    return _seenAssignments = {
      if (raw != null) ...(jsonDecode(raw) as List).cast<String>(),
    };
  }

  /// Looks for decks set in the learner's classes since they last looked,
  /// at most every [assignmentsCheckEvery] unless [force]. There is no push
  /// yet, so this runs on launch and when the app comes back. Offline, it
  /// tries again next time.
  Future<void> checkAssignments({bool force = false}) async {
    if (circles == null || user == null) return;
    final at = now();
    final last = _assignmentsCheckedAt;
    if (!force && last != null && at.difference(last) < assignmentsCheckEvery) {
      return;
    }
    _assignmentsCheckedAt = at;
    try {
      final seen = await _seen();
      final found = <({Circle circle, Assignment assignment})>[];
      for (final c in await myCircles()) {
        if (c.kind != CircleKind.classroom || c.owner) continue;
        for (final a in (await circle(c.id)).assignments) {
          // A student's progress holds only their own count.
          final learned = a.progress.values.fold(0, max);
          if (seen.contains(a.id) || (a.total > 0 && learned >= a.total)) {
            continue;
          }
          found.add((circle: c, assignment: a));
        }
      }
      found.sort((a, b) => a.assignment.due.compareTo(b.assignment.due));
      newAssignments = found;
      notifyListeners();
    } on Object {
      // Offline or signed out on the server: asked again next time.
      _assignmentsCheckedAt = null;
    }
  }

  /// The learner opened a class and saw [assignments]: Home stops
  /// announcing them.
  Future<void> sawAssignments(Iterable<Assignment> assignments) async {
    final ids = {for (final a in assignments) a.id};
    if (ids.isEmpty) return;
    final seen = await _seen();
    if (seen.containsAll(ids)) return;
    seen.addAll(ids);
    newAssignments = [
      for (final n in newAssignments)
        if (!ids.contains(n.assignment.id)) n,
    ];
    notifyListeners();
    try {
      await store.setMeta(_seenAssignmentsKey, jsonEncode([...seen]));
    } on Object {
      // Not kept: announced again after a restart, which is harmless.
    }
  }

  /// The Monday of this week, `yyyy-mm-dd`.
  String get weekStart {
    final today = DateUtils.dateOnly(now());
    return dayKey(today.subtract(Duration(days: today.weekday - 1)));
  }

  /// A circle with this week's study days, and a class's decks set.
  Future<CircleDetail> circle(String id) async =>
      _circles().detail(await _token(), id, weekStart);

  Future<void> updateCircle(String id, String name, int goal) async =>
      _circles().update(await _token(), id, name: name.trim(), goal: goal);

  Future<void> leaveCircle(String id) async =>
      _circles().leave(await _token(), id);

  Future<void> removeFromCircle(String id, String member) async =>
      _circles().remove(await _token(), id, member);

  /// Sets [deck] for class [id], due [due]: shares the deck (keeping its
  /// code if already shared) and sets that.
  Future<void> assignDeck(String id, Deck deck, DateTime due) async {
    final code = await shareDeck(deck);
    await _circles().assign(await _token(), id, code, dayKey(due));
  }

  Future<void> unassign(String id, String assignment) async =>
      _circles().unassign(await _token(), id, assignment);

  /// The learner's copy of the deck shared as [code], if they added it.
  Deck? deckFrom(String code) =>
      allDecks.where((d) => d.source == code).firstOrNull;

  /// Opens an assignment's deck: the learner's copy, made now if needed.
  Future<Deck> assignedDeck(Assignment a) async =>
      deckFrom(a.shareCode) ?? addSharedDeck(await openSharedDeck(a.shareCode));

  /// Unblocks everyone the learner blocked.
  Future<void> unblockAll() async {
    final repo = shares;
    if (repo == null) throw const ShareException(ShareError.unavailable);
    await repo.unblockAll(await _token());
  }

  /// Stops sharing [deck]; its link and code stop working.
  Future<void> unshareDeck(Deck deck) async {
    final code = sharedDecks[deck.id];
    final repo = shares;
    if (code == null || repo == null) return;
    final token = await auth.idToken();
    if (token == null) throw const ShareException(ShareError.unauthorized);
    try {
      await repo.unpublish(token, code);
    } on ShareException catch (e) {
      if (e.error != ShareError.notFound) rethrow;
    }
    sharedDecks.remove(deck.id);
    publicDecks.remove(deck.id);
    _put(RecordKind.share, deck.id, null);
    commit();
  }

  /// The deck shared under [code]. Throws [ShareException].
  Future<SharedDeck> openSharedDeck(String code) {
    final repo = shares;
    if (repo == null) throw const ShareException(ShareError.unavailable);
    return repo.open(code);
  }

  /// Copies [shared] into a deck of the learner's own, with new ids, so it
  /// is learned like any deck they made.
  Deck addSharedDeck(SharedDeck shared) {
    final deck = Deck(
      id: newId(),
      title: shared.title,
      description: shared.description,
      icon: shared.icon,
      source: shared.code.isEmpty ? null : shared.code,
      language: shared.language,
      words: [
        for (final w in shared.words)
          FlashWord(
            id: newId(),
            word: w.word,
            meaning: w.meaning,
            phonetic: w.phonetic,
            example: w.example,
            partOfSpeech: w.partOfSpeech,
            definition: w.definition,
          ),
      ],
    );
    addDeck(deck);
    return deck;
  }

  /// Renames [deck], changes its description and gives it [icon]. Any
  /// deck can be: for one hifive provides, only these are stored, as a deck
  /// record that restoring lays over the bundled deck; its words and the
  /// learner's progress stay as they are.
  void editDeck(
    Deck deck, {
    required String title,
    String? description,
    required int icon,
  }) {
    deck
      ..title = title.trim().isEmpty ? deck.title : title.trim()
      ..description = description?.trim() ?? deck.description
      ..icon = icon;
    _put(RecordKind.deck, deck.id, deckData(deck, deck.createdAt ?? now()));
    commit();
  }

  void addDeck(Deck deck) {
    deck.createdAt ??= now();
    _carryMemory(deck.words);
    allDecks.add(deck);
    _put(RecordKind.deck, deck.id, deckData(deck, deck.createdAt!));
    _putWords(deck, deck.words);
    commit();
  }

  /// Whether the learner may delete [deck]: their own decks and saved
  /// words, never a deck hifive provides.
  bool canDelete(Deck deck) => !_allBuiltIn.any((d) => d.id == deck.id);

  /// Deletes one of the learner's decks and its cards. Their reviews stay in
  /// the log, so the same word added again keeps its memory. A deck shared
  /// by link stops being shared first; offline, the share stays on the
  /// server and the deck is deleted anyway.
  Future<void> deleteDeck(Deck deck) async {
    if (!canDelete(deck)) return;
    if (sharedDecks.containsKey(deck.id)) {
      try {
        await unshareDeck(deck);
      } on Object {
        sharedDecks.remove(deck.id);
        publicDecks.remove(deck.id);
        _put(RecordKind.share, deck.id, null);
      }
    }
    allDecks.removeWhere((d) => d.id == deck.id);
    for (final w in deck.words) {
      _put(RecordKind.word, w.id, null);
    }
    _put(RecordKind.deck, deck.id, null);
    commit();
  }

  void addWords(Deck deck, List<FlashWord> words) {
    _carryMemory(words);
    deck.words.addAll(words);
    _putWords(deck, words);
    commit();
  }

  /// Gives new [cards] the memory of a card already holding the same word,
  /// as a reload would, so a word learned elsewhere doesn't come back as
  /// new until then.
  void _carryMemory(Iterable<FlashWord> cards) {
    final known = uniqueWords;
    for (final card in cards) {
      final key = wordKey(card.word);
      final had = known[key];
      if (had != null && !identical(had, card)) {
        copyMemory(had, card);
      } else if (had == null) {
        // No card holds the word now (its deck was deleted): its reviews
        // are still in the log, so replay them, as a reload would.
        final events = [
          for (final e in reviewLog)
            if (e.word == key) e,
        ]..sort((a, b) => a.at.compareTo(b.at));
        for (final e in events) {
          applyReview(card, e);
        }
      }
    }
  }

  void _putWords(Deck deck, List<FlashWord> words) {
    final base = now();
    for (var i = 0; i < words.length; i++) {
      // A millisecond apart, so the cards keep their order.
      final at = base.add(Duration(milliseconds: i));
      _put(RecordKind.word, words[i].id, wordData(words[i], deck.id, at));
    }
  }

  /// "Đặt lại lịch": every word in [deck] starts again as new. A word is one
  /// memory, so its cards in other decks start again too, as they would
  /// after a reload.
  void resetSchedule(Deck deck) {
    final at = now();
    final reset = <String>{};
    for (final word in deck.words) {
      final key = wordKey(word.word);
      if (!reset.add(key)) continue;
      final event = ReviewEvent(
        id: newId(),
        wordId: word.id,
        at: at,
        rating: ReviewEvent.reset,
        word: key,
      );
      reviewLog.add(event);
      _put(RecordKind.review, event.id, event.toJson());
    }
    for (final w in decks.expand((d) => d.words)) {
      if (reset.contains(wordKey(w.word))) resetCard(w);
    }
    for (final w in deck.words) {
      resetCard(w);
    }
    commit();
  }

  /// Hides every result dated before now, here and, after sync, on other
  /// devices; a lesson finished later elsewhere stays.
  void clearHistory() {
    history.clear();
    _put(RecordKind.historyCleared, 'history', {'at': now().toIso8601String()});
    commit();
  }

  void saveGameProgress(Map<String, dynamic> progress) {
    gameResume = progress;
    _device('gameResume', progress);
    commit();
  }

  /// A game ended with [score]. [game] names one other than FlowLetter
  /// (`choice`), whose best is kept apart from FlowLetter's [bestScore].
  void finishGame(int score, {required bool clearResume, String? game}) {
    gamesPlayed++;
    totalXp += score;
    if (game == null) bestScore = max(bestScore, score);
    _put(RecordKind.game, newId(), {
      'score': score,
      'at': now().toIso8601String(),
      'game': ?game,
    });
    gameResults.add(GameResult(now(), score, game: game));
    if (clearResume) {
      gameResume = null;
      _device('gameResume', null);
    }
    commit();
  }

  /// Whole days since the first recorded use, counting older saved data from
  /// its earliest session because the first-use date was not stored then.
  /// Sample results are dated before any use, so they don't count.
  int get daysWithHifive {
    var first = firstUse;
    for (final session in history) {
      if (session.isExample) continue;
      if (session.date.isBefore(first)) first = session.date;
    }
    return DateUtils.dateOnly(now())
        .difference(DateUtils.dateOnly(first))
        .inDays;
  }

  /// Days the learner studied: a finished lesson, any rating of a word
  /// (Flashcard, Ôn hôm nay, the break after focus), a minute of
  /// listening, or a scored speaking take. Sample results don't count; a focus session alone doesn't
  /// either.
  Set<String> get studyDays => {
    for (final h in history)
      if (!h.isExample) dayKey(h.date),
    for (final r in rated) dayKey(r.event.at),
    ...listenLog.studyDays,
    for (final s in spoken) dayKey(s.at),
    for (final c in combined.values) dayKey(c.at),
    for (final r in readings.values)
      for (final v in r.visits) dayKey(v.at),
  };
  // Days step by the calendar, not by 24 hours: a day around a daylight
  // saving change is 23 or 25 hours long.
  int get streak {
    final days = studyDays;
    final n = now();
    var date = DateTime(n.year, n.month, n.day);
    DateTime dayBefore(DateTime d) => DateTime(d.year, d.month, d.day - 1);
    if (!days.contains(dayKey(date))) date = dayBefore(date);
    var count = 0;
    while (days.contains(dayKey(date))) {
      count++;
      date = dayBefore(date);
    }
    return count;
  }

  int get longestStreak {
    final dates = studyDays.toList()..sort();
    var longest = 0, current = 0;
    DateTime? previous;
    for (final key in dates) {
      // Parsed as UTC, where every day is 24 hours long.
      final d = DateTime.parse('${key}T00:00:00Z');
      current = previous != null && d.difference(previous).inDays == 1
          ? current + 1
          : 1;
      if (current > longest) longest = current;
      previous = d;
    }
    return longest;
  }

  static String dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);
  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

/// No coach: a talk gets no AI feedback.
class _NoSpeakingCoach implements SpeakingCoach {
  const _NoSpeakingCoach();
  @override
  Future<SpeakingFeedback> feedback({
    required String? idToken,
    required Language language,
    required String level,
    required String topic,
    required List<RoundStats> rounds,
  }) async =>
      throw const SpeakingFeedbackException(SpeakingFeedbackError.unavailable);
}

/// No checker: every answer but a model one is checked offline.
class _NoSentenceChecker implements SentenceChecker {
  const _NoSentenceChecker();
  @override
  Future<CombineCheck> check({
    required String? idToken,
    required Language language,
    required String level,
    required CombineSet set,
    required String answer,
  }) async => throw const CombineCheckException(CombineCheckError.unavailable);
}

/// No translator: only the phone translates.
class _NoTranslator implements SentenceTranslator {
  const _NoTranslator();
  @override
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  }) async => throw const TranslateException(TranslateError.unavailable);
}

/// No checker: a recital is kept without the AI's verdict.
class _NoRecallChecker implements RecallChecker {
  const _NoRecallChecker();
  @override
  Future<ReadingRecall> check({
    required String? idToken,
    required Language language,
    required String level,
    required String title,
    required String text,
    required List<String> questions,
    required String summary,
  }) async => throw const RecallCheckException(RecallCheckError.unavailable);
}
