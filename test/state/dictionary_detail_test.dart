import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/state/state.dart';

import '../domain/dictionary/lookup_test.dart'
    show detailsVersion, packBytes, packInfo;
import '../helpers.dart';

/// The Worker's full entries, counting the calls.
class _Server implements DictionaryDetails {
  var calls = 0;
  var fail = false;
  int version;
  _Server(this.version);

  final reported = <(int, List<String>)>[];

  @override
  Future<void> reportMisses({
    required String pair,
    required int version,
    required List<String> queries,
    required String idToken,
  }) async {
    if (fail) {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    }
    reported.add((version, queries));
  }

  @override
  Future<Map<String, DictionaryDetailBody>> fetch({
    required String pair,
    required List<String> keys,
    required String idToken,
  }) async {
    calls++;
    if (fail) {
      throw const DictionaryDetailException(DictionaryDetailError.unavailable);
    }
    return {
      for (final k in keys)
        if (k == 'bank')
          k: DictionaryDetailBody(
            version,
            jsonEncode([
              {
                'word': 'bank',
                'pos': 'NOUN',
                'senses': [
                  {
                    'vi': ['ngân hàng'],
                    'def': 'A place that keeps money.',
                    'def_vi': 'Nơi giữ và cho vay tiền.',
                    'examples': [
                      {
                        'text': 'I went to the bank.',
                        'vi': 'Tôi đến ngân hàng.',
                      },
                    ],
                    'synonyms': ['lender'],
                  },
                  'malformed',
                ],
              },
              {'pos': 'VERB'},
            ]),
          ),
    };
  }
}

void main() {
  late Directory dir;
  late _Server server;
  setUp(() async {
    dir = Directory.systemTemp.createTempSync('hifive-dict-detail');
    await SqliteDictionaryStore(dir.path).install(packInfo(), packBytes());
    server = _Server(detailsVersion);
  });
  tearDown(() => dir.deleteSync(recursive: true));

  Future<AppState> make({bool signedIn = true}) async {
    final state = fresh(
      dictionaryStore: SqliteDictionaryStore(dir.path),
      dictionaryDetails: server,
      dictionaryDetailCache: SqliteDictionaryDetailCache(dir.path),
      auth: MemoryAuthService(
        signedIn: signedIn
            ? const AuthUser(
                uid: 'u1',
                email: 'a@b.c',
                method: AuthMethod.google,
              )
            : null,
      ),
    );
    await state.load();
    return state;
  }

  test('a word comes from the server once, then from the device', () async {
    final state = await make();
    final bank = await state.dictionaryDetail('Bank');
    expect(bank, hasLength(1));
    final sense = bank.single.senses.single;
    expect(sense.meanings, ['ngân hàng']);
    expect(sense.explanation, 'Nơi giữ và cho vay tiền.');
    expect(sense.examples.single.meaning, 'Tôi đến ngân hàng.');
    expect(sense.synonyms, ['lender']);

    server.fail = true;
    final again = await make();
    expect((await again.dictionaryDetail('bank')).single.word, 'bank');
    expect(server.calls, 1);
    expect(await again.dictionaryDetail('nothing'), isEmpty);
  });

  test(
    'a word kept from another pack is asked again, and kept when offline',
    () async {
      server.version = detailsVersion - 1;
      final state = await make();
      await state.dictionaryDetail('bank');
      expect(server.calls, 1);
      server.fail = true;
      expect((await state.dictionaryDetail('bank')).single.word, 'bank');
      expect(server.calls, 2);
    },
  );

  test('signed out, nothing is asked', () async {
    final state = await make(signedIn: false);
    expect(await state.dictionaryDetail('bank'), isEmpty);
    expect(server.calls, 0);
  });

  test(
    'missed words are sent with the pack version and kept when offline',
    () async {
      final state = await make();
      state.noteDictionaryMiss('  Zorb   Ball ');
      state.noteDictionaryMiss('zorb ball');
      state.noteDictionaryMiss('x');
      server.fail = true;
      await state.flushDictionaryMisses();
      expect(server.reported, isEmpty);
      server.fail = false;
      state.noteDictionaryMiss('blorpt');
      await state.flushDictionaryMisses();
      expect(server.reported.single.$1, packInfo().version);
      expect(server.reported.single.$2, ['zorb ball', 'blorpt']);
      // Sent once only.
      await state.flushDictionaryMisses();
      expect(server.reported, hasLength(1));
    },
  );

  test('signed out, missed words are not sent', () async {
    final state = await make(signedIn: false);
    state.noteDictionaryMiss('zorbing');
    await state.flushDictionaryMisses();
    expect(server.reported, isEmpty);
  });

  test(
    "a card's examples: its own, then the kept entry's, never asking",
    () async {
      final state = await make();
      final card = FlashWord(
        id: 'c',
        word: 'bank',
        meaning: 'ngân hàng',
        example: 'The bank opens at nine.',
      );
      // Nothing kept yet: only the card's own, and the server isn't asked.
      expect(await state.cardExamples(card), ['The bank opens at nine.']);
      expect(server.calls, 0);

      await state.dictionaryDetail('bank');
      expect(server.calls, 1);
      expect(await state.cardExamples(card), [
        'The bank opens at nine.',
        'I went to the bank.',
      ]);
      expect(server.calls, 1);

      final bare = FlashWord(id: 'd', word: 'bank', meaning: 'ngân hàng');
      expect(await state.cardExamples(bare), ['I went to the bank.']);
      final unknown = FlashWord(id: 'e', word: 'zzz', meaning: '?');
      expect(await state.cardExamples(unknown), isEmpty);
    },
  );
}
