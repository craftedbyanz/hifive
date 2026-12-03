import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

import 'app/app.dart';
import 'core/services/clip_player.dart';
import 'data/data.dart';
import 'firebase_options.dart';

/// The sync Worker's address, set with `--dart-define=HIFIVE_API=https://…`.
/// Without it the app runs offline-only and never syncs.
const _api = String.fromEnvironment('HIFIVE_API');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final dir = await getApplicationSupportDirectory();
  final state = createAppState(
    store: SqliteRecordStore.open('${dir.path}/hifive.db'),
    legacy: LocalAppRepository(),
    auth: FirebaseAuthService(
      iosClientId: DefaultFirebaseOptions.currentPlatform.iosClientId,
      // On since team 7GH7MJS7R2 signs Sign in with Apple (16 November
      // 2026); `--dart-define=HIFIVE_APPLE_SIGN_IN=false` hides it, as a
      // personal team needs.
      appleSignIn: const bool.fromEnvironment(
        'HIFIVE_APPLE_SIGN_IN',
        defaultValue: true,
      ),
      // The web OAuth client from google-services.json (client_type 3).
      webClientId: '440247164777-9q60d3r0p8s09t13igr9cbin8o1n59t2.apps.googleusercontent.com',
    ),
    sync: _api.isEmpty ? null : HttpSyncService(Uri.parse(_api)),
    catalog: _api.isEmpty ? null : HttpCatalogRepository(Uri.parse(_api)),
    dictionaryStore: SqliteDictionaryStore(dir.path, background: true),
    dictionaryPacks: _api.isEmpty ? null : HttpDictionaryPacks(Uri.parse(_api)),
    dictionaryDetails: _api.isEmpty
        ? null
        : HttpDictionaryDetails(Uri.parse(_api)),
    dictionaryDetailCache: SqliteDictionaryDetailCache(dir.path),
    recordedStore: SqliteRecordedStore(dir.path),
    recordedPacks: _api.isEmpty ? null : HttpRecordedPacks(Uri.parse(_api)),
    clips: PlatformClipPlayer(),
    shares: _api.isEmpty ? null : HttpShareRepository(Uri.parse(_api)),
    circles: _api.isEmpty ? null : HttpCircleRepository(Uri.parse(_api)),
    leaderboards: _api.isEmpty
        ? null
        : HttpLeaderboardRepository(Uri.parse(_api)),
    deckGenerator: _api.isEmpty ? null : HttpDeckGenerator(Uri.parse(_api)),
    journalReviewer: _api.isEmpty ? null : HttpJournalReviewer(Uri.parse(_api)),
    speakingCoach: _api.isEmpty ? null : HttpSpeakingCoach(Uri.parse(_api)),
    sentenceChecker: _api.isEmpty ? null : HttpSentenceChecker(Uri.parse(_api)),
    recallChecker: _api.isEmpty ? null : HttpRecallChecker(Uri.parse(_api)),
    sentenceTranslator: _api.isEmpty
        ? null
        : HttpSentenceTranslator(Uri.parse(_api)),
    // No sample decks or results: learners start from hifive's catalog.
    sampleDecks: false,
  );
  await state.load();
  runApp(HifiveApp(state: state));
}
