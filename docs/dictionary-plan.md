# Dictionary plan

Goal: a learner types a word, sees its meaning, pronunciation and an example, and adds it to a deck in one tap, instead of typing the word and its meaning by hand (`AddWordSheet` today). The same dictionary later replaces the hard-coded glosses that lessons and listening use (`dictionaryMeaning` in `lib/features/learning/dictionary.dart`).

Status: **P0 and P1 built on 15 November 2026** with the proposed answers to the decisions below: both Wiktionary editions, ipa-dict, CEFR-J, FrequencyWords and Tatoeba, the pack under CC BY-SA; one card per word with up to three meanings; Vietnamese explanations for every interface for now; no machine translation; offensive senses removed; the core pack downloaded after launch. Not built yet: the Worker full-pack lookup (step 9), lessons and listening using the dictionary (P2), the reviewed core list and "Báo nghĩa sai" (P3), and "Bộ mới…" in the deck picker.

What exists:

- **Since pack 3 (29 November 2026) the dictionary comes from vilex** (`../vilex`, its `docs/plan.md` step 9), which replaced hifive's own builder (`tool/dictionary/build.py`, removed with pack 2 on 30 November 2026). `python3 -m vilex export en --version <n>` writes three files into `../vilex/build/export/en-vi/`:
  - `<n>.sqlite.gz`, the **lite pack** the app downloads: pack 2's tables and columns (so the app reads it unchanged) plus `entry.vid`, the vilex id. It holds what search needs: headword, part of speech, level, rank, IPA, the Vietnamese meaning of each sense with its labels, and one open-source example (Tatoeba, else Wiktionary). Pack 4: 41,284 entries for 36,343 headwords, 4.9 MB gzip; its `topic` table links each meaning to its topics (26, from vilex's `domains`), and `meta.details_version` (3) names the export D1 holds, so pack 4 needed no D1 reload. Every entry has a Vietnamese meaning; rude senses stay, labelled `vulgar` or `offensive`.
  - `<n>.sql`, the **full entries** for D1's `dictionary_entry` (migration `0006`): per headword, every sense with its learner definition, Vietnamese explanation, examples with translation, synonyms, antonyms and topics, and the word's phrases. This is the work that cost AI money, so it never ships in a file anyone can unzip.
  - `<n>.json`, the pack's entry for `worker/catalog/manifest.json`.
- The Worker serves the lite pack from its static assets at `/v1/catalog/dictionary/en-vi/<version>.sqlite.gz`, cached for good, and the full entries at `GET /v1/dictionary/en-vi?key=…` (`worker/src/dictionary.ts`): signed in only, up to 50 keys a call and 2,000 a day per account (`dictionary_usage`), so the data can't be copied through the API.
- The app checks the manifest about once a day (`AppState.refreshDictionary`), verifies size and SHA-256, inflates it to `dictionary-en-vi.db` and opens it read-only. A failed download or check keeps the installed pack. Search, suggestions and reverse lookup stay on the device.
- Opening a word (`DictionaryEntryScreen`) asks `AppState.dictionaryDetail`: the device's `dictionary-details.db` (`SqliteDictionaryDetailCache`) when it holds the word for the installed pack's version, else the Worker (`HttpDictionaryDetails`), whose answer is then kept. Offline, signed out or over the limit, it shows what the device kept from an earlier pack, or nothing; signed out, the page says that signing in shows explanations, examples and synonyms. A card from a pack entry without an example takes the first full example. The page shows each full sense as a card: the meaning, its Vietnamese explanation (VI) and English definition (EN), up to two examples to hear, and synonyms and antonyms as chips that open their own entry. In search, the first result, when it is the word typed, also shows its main sense's VI and EN explanations, fetched 0.45 s after typing stops (one lookup a word, kept on the device); signed out or offline it shows the meanings alone.
- `DictionaryScreen` (from the search bar under the greeting on Home, "Thêm từ" in a deck and the deck list's search bar; a word added without a chosen deck goes to "Từ đã lưu", which today's review shows first) and `DictionaryEntryScreen`. The "Nguồn dữ liệu từ điển" page under Profile was removed on 2 December 2026 at the owner's request.
- Scanning words from the camera or a photo (iOS), below under "Scan".
- **Decks from a topic** (pack 4 on, `AppState.topicDeck`): the new-deck form offers the dictionary's 26 topics as chips under the name ("CHỦ ĐỀ CÓ SẴN", everyday ones first, `lib/domain/dictionary/topics.dart`). Picking one, or typing its name, makes "Generate Deck" take the words from the pack on the device instead of AI: instant, offline and with no daily limit. `pickTopicWords` takes the learner's level first, then one below, one above, two below, other graded levels, then common ungraded words (rank ≤ 30,000), shuffling the most frequent of each band so two decks on a topic differ; words already in a deck are left out, and each card shows the meaning the topic is about (*bank* under nature would show its river sense). Rude senses are never tagged. Any other name still asks AI (Workers AI) for the words. Home's "Hifive đề xuất" chips use the same picking (`openTopicDeck`, `TopicDeckSheet`): each names a few topics (Du lịch: travel, places; Kinh doanh: work, money; Mua sắm: clothes, money; Sức khỏe: health, body; Xã hội: people, feelings, politics; IELTS: education, science, technology, law; Đời sống: home, time, nature; Giải trí: entertainment, sports, arts; Ẩm thực: food), the learner chooses only how many words on the same ruler as New Deck (`WordCountPicker`), and the deck opens; "Làm tôi bất ngờ" takes every topic.

**Korean (`ko-vi`, pack 1, 2 December 2026).** vilex's Korean dictionary (krdict with Vietnamese, every entry AI-filled) is the second pack: 54,209 entries for 49,978 headwords, 9.0 MB gzip. Choosing Korean as the study language (Profile → language) opens it, downloading it the first time; recent lookups are kept per pack. Its `entry` table has `hangul`, `rr`, `hanja` and `hanviet` instead of `uk` and `us`: the app shows the pronunciation as `[학꾜] hakgyo`, the hanja with their Hán-Việt reading (學校 · học hiệu) under the word, krdict's level by name (Sơ cấp, Trung cấp, Cao cấp; a topic deck counts A1–A2 as beginner, B1–B2 intermediate, C1–C2 advanced), and the definition as KO. A word typed as a sentence writes it is read back to its dictionary form (`lib/domain/dictionary/korean.dart`: 학교에서 → 학교, 갔어요 → 가다, 더워요 → 덥다); the pack's `form` table already has krdict's conjugations. "Generate Deck" asks the Worker for Korean words in Hangul.

To publish a new pack:

1. In vilex: `python3 -m vilex export <en|ko> --version <next>`, with `--details <m>` when the full entries are unchanged since export `<m>` (then skip step 3).
2. Copy `<next>.sqlite.gz` to `worker/catalog/dictionary/en-vi/` and put `<next>.json` under `dictionaries.en-vi` in `worker/catalog/manifest.json`.
3. Load the full entries: `(cd worker && npx wrangler d1 execute hifive --remote --file ../../vilex/build/export/en-vi/<next>.sql)` (first `npm run migrate:remote` once for migration 0006).
4. Run `scripts/check.sh`, commit, deploy the Worker.

Apps only fetch the newest pack, and every pack keeps the tables and columns older apps read, so an earlier pack can be removed from `worker/catalog` once a newer one is published.

Not built yet: fetching the full entries of a deck's words ahead of time (today only words the learner opens are kept for offline use), encrypting the lite pack and the cache on the device.

## How other apps do it

Research from 15 November 2026. Most app details come from store pages, help centres and third-party write-ups, not from using the apps.

| Pattern | Apps | Lesson for hifive |
|---|---|---|
| Look up in a dictionary, then "add to list" | Vocabulary.com, Cambridge +Plus (personal lists retired 30 Sep 2026), TFlat, MochiVocab, Memrise word lists | One tap from result to deck. Memrise learners complain they cannot add words its dictionary lacks, so manual entry must stay |
| Suggestions while creating a card | Quizlet (term and definition suggestions, Auto-define, editable) | Let the learner pick a sense and edit it before saving |
| Capture in context | LingQ, Readlang, eJOY, Kindle Vocabulary Builder | Keep the sentence the word came from. Kindle saves every lookup and lists bloat, so save only on an explicit tap |
| Generate from a list or topic | Lingvist Custom Decks | Already covered by `DeckGenerator` ("Thêm thẻ") |
| Triage known / to learn | WordUp | A later step; learners dislike losing the choice |

## Sources

Every row was downloaded and measured on 15 November 2026, unless the row says otherwise. Coverage is measured against the CEFR-J Wordlist (A1–B2, 7,799 headwords).

| Source | Role | What it adds | Measured | Licence |
|---|---|---|---|---|
| **Vietnamese Wiktionary** via kaikki.org (`vi-extract.jsonl.gz`, 33 MB) | Main Vietnamese meanings | Hồ Ngọc Đức's FVDP English–Vietnamese dictionary (109,000 entries), imported with the author's permission | 119,098 English words; Vietnamese meaning for 96–97% of A1–B2; IPA on 11% of entries; examples on 9% | CC BY-SA 4.0 / GFDL |
| **English Wiktionary** via kaikki.org (English words, 534 MB gz) | Sense order, IPA, examples, phrasal verbs, inflections, Vietnamese translations of common senses | Senses ordered by commonness; one entry per etymology (*lead* "chì" /led/ vs "dẫn" /liːd/); `form_of` (*went* → *go*); `alt_of` (*colour* → *color*); phrasal verbs | 1.36 M words; Vietnamese translations for 16,755 words, concentrated where they matter (A1 90%, A2 76%, B1 60%, B2 45%); IPA ~95% of A1–B2 | CC BY-SA 4.0 / GFDL |
| **ipa-dict** (`en_US`, `en_UK`) | IPA fallback | 126 k US and 65 k UK pronunciations | ~98% of A1–B2 | MIT |
| **CEFR-J Wordlist 1.5** + **Octanove C1/C2** | Level tags, ranking, part of speech per level | 7,799 A1–B2 and 2,137 C1–C2 headwords | — | CEFR-J: free for commercial use with citation (Tono Laboratory, TUFS). Octanove: CC BY-SA 4.0 |
| **FrequencyWords** (OpenSubtitles 2018, `en_50k`) | Ranking suggestions and reverse search | Spoken-language frequency | — | CC BY-SA 4.0 |
| **Tatoeba** EN–VI pairs | Example sentences with a Vietnamese translation | 23,277 pairs, 149 Vietnamese contributors | Short pair containing the exact word: A1 93%, A2 76%, B1 53%, B2 31% | CC BY 2.0 FR (credit each sentence's author) |
| **hifive curated** (catalog + bundled decks + a reviewed core list) | Highest priority for the words it covers | Hand-picked meaning, example and level | 36 catalog words today | Ours |

Checked and not used:

- **dictionaryapi.dev**: no stated licence, unclear rate limits, listed as dead in places.
- **Open Multilingual Wordnet**: has no Vietnamese wordnet.
- **Wikidata lexemes**: CC0, but few English senses carry Vietnamese glosses.
- **Oxford 3000 and English Vocabulary Profile**: proprietary.
- **FVDP raw files** (GPL): the same data is already in Vietnamese Wiktionary under CC BY-SA.
- **On-device machine translation** (ML Kit: Vietnamese supported, ~30 MB model; Apple Translation: iOS 18+, while the app targets iOS 15.0): kept as an optional last fallback, pending a decision. It is ML, and single-word output is weak.

## Build pipeline

vilex builds the dictionary (`../vilex/docs/plan.md`): which sources give which field, how senses are filtered, labelled and enriched, and how the pack is exported. Until pack 2 hifive built packs itself with `tool/dictionary/build.py`; its rules moved to vilex, and git history has the old text of this section.

What the app relies on:

- The pack's tables: `entry` (one row per word, part of speech and etymology, `pos_rank` ordering them), `form` (inflection → lemma), `alt` (variant → canonical), `meta`, and a contentless FTS5 table `vi_index` over the Vietnamese meanings with `remove_diacritics 2`, for reverse search. The app's `package:sqlite3` 3.9 bundles SQLite with FTS5 on iOS and Android, so FTS5 does not depend on the OS build.
- The pack is reference data: not records, not synced, and an unreadable pack never sets `storageError`. A new version is swapped in only after its checksum matches.

## Missing words

Words learners look up that the pack lacks are collected on the server, so the next pack can add the ones many learners want. Search runs on the device, so the server only hears about a miss when the app tells it.

- **What counts as a miss** (`DictionaryScreen`): a query with no entry, phrase or meaning, that also doesn't begin a known word (*beauti* is still being typed). It counts once the learner stays on it for 1.5 s, searches it with the keyboard, or adds it by hand; one passed through while typing doesn't.
- **On the device** (`AppState.noteDictionaryMiss`): normalized (trimmed, lower-case, single spaces), 2 to 40 characters, at most 20 waiting, kept in memory only. They are sent when the dictionary page closes (`flushDictionaryMisses`), signed in; offline they wait for the next close.
- **On the server**: `POST /v1/dictionary/<pair>/misses` with `{ version, queries }` (`worker/src/dictionary.ts`), at most 20 queries a call, each needing a letter. Table `dictionary_miss` (migration `0007`) keeps one row per pair, query and account, with the days that account missed it and the newest pack version it was missing from, so one learner searching every day counts once. An account adds at most 100 new or renewed rows a day; its rows go when the account is deleted.
- **Reading them**: `(cd worker && npm run misses)` lists the 200 queries the most learners missed, with their days, newest pack and last day. Queries come from learners' typing, so they can hold names or other personal text: read them to choose words for vilex, don't publish the list.

## Lookup flow

All candidates are gathered, then shown as **one grouped list**. The learner never sees numbered steps.

1. **Normalise:**
   - Trim; collapse spaces, hyphens and underscores; ’ → '.
   - Drop a leading "to " and a single trailing full stop (*a.m.* keeps its dots).
   - Keep the typed case for ranking.
   - Ignore input while the IME is still composing (Telex/VNI).
   - Search fields have autocorrect and auto-capitalisation off.
2. **Reject:**
   - Empty input, or no letters (*123*, *!!!*): show nothing.
   - More than 6 words or 60 characters: "Hãy nhập một từ hoặc cụm từ", and later offer to split a pasted sentence.
3. **Vietnamese input:** if the text has Vietnamese diacritics, search meanings only. Without diacritics (*con meo*), Vietnamese is tried only after English finds nothing, because *ban* is English too.
4. **English candidates, all collected:**
   - Exact entries for the normalised text.
   - Lemma of an inflection, restricted to the same part of speech. *saw* shows "cái cưa" and "quá khứ của see (verb)", not the noun *see* "toà giám mục".
   - Spelling variant (*colour* → *color*); spaced or joined forms (*e-mail*, *email*, *ice cream*).
   - Contractions from a fixed table (*I'm* = I am, *don't* = do not) show the expansion and the parts.
   - Phrases, in this order:
     - Inflected head (*looked after* → *look after*).
     - Object pronoun removed (*turn it off* → *turn off*).
     - Possessive → *one's* (*make up my mind* → *make up one's mind*).
     - Trailing particle dropped (*run out of* → *run out*).
5. **Rank:**
   - Entries with a Vietnamese meaning before `needsMeaning` entries.
   - Then exact case.
   - Then CEFR-J's part of speech for that word.
   - Then direct matches before links.
   - Then common before rare.
   - Abbreviations and names come last unless the input is capitalised.
   - A word that is also an inflection shows both: *left* "trái" and "quá khứ của leave".
6. **Prefix suggestions** (3+ letters), ranked by frequency, then level.
7. **"Có phải…?"** when there is no exact match:
   - Damerau–Levenshtein distance ≤ 1 for words of up to 5 letters, ≤ 2 for longer ones.
   - Only against common words (level or rank ≤ 30,000), one suggestion per word.
   - *recieve* → receive, *acommodate* → accommodate. Rare words are excluded so they don't win, as *covin* did for *COVID* in the first prototype.
8. **Vietnamese reverse search:**
   - Match meanings with diacritics folded.
   - Rank common words first, then words whose first meaning matches, then exact meaning matches.
   - *xin lỗi* → sorry, apologize; *đẹp* → beautiful.
9. **Not in core:** with network, ask the Worker's full pack; cache what comes back. Without network: "Chưa có trong từ điển ngoại tuyến".
10. **Machine translation** (only if approved): labelled "Dịch máy — nên kiểm tra lại".
11. **Manual entry:** always offered at the bottom ("Tự nhập '<từ>'"), with the word prefilled and IPA and example attached when any source had them.

Typing quickly must not show stale results: each query cancels the previous one, with a ~200 ms debounce. Performance must be measured on the iPhone and the Android emulator with the full core pack. If fuzzy matching is slow, the build precomputes a SymSpell-style delete index.

## Adding a word

- **Result row:**
  - Word, IPA (accent follows the TTS voice), part of speech, up to 3 short meanings.
  - 🔊, level chip, [+].
  - Tap the row for all senses, the example and its translation, and the source.
- **[+]:**
  - Adds a `FlashWord` with the chosen meaning (default: the first; tap senses to choose), that entry's IPA, the example, part of speech, and the English definition.
  - The card is a snapshot: a new pack never rewrites it.
  - The sheet stays open, counts what was added, and allows undo.
- **`needsMeaning` entries:** [+] opens the manual form with the word, IPA, English definition and example filled, and the meaning still to type. `FlashWord.meaning` is required, and exercises grade it.
- **States:** "Đã có trong bộ này" when the deck already has the word; "Đang học ở <bộ>" when another deck has it. One word in several decks is one memory (`wordKey`), so adding it doesn't restart learning.
- **Where it goes:** opened from a deck, it adds to that deck. Opened from the global search, it adds to a deck picker that defaults to "Từ đã lưu". Check whether catalog and built-in decks may take learner words before building.
- **Lessons and listening** later open the same entry card, and saving keeps the source sentence as the example.

## Phrases and examples

Built on 30 November 2026, decided with the product owner: a phrase is a card of its own, with its own memory.

- A word's entry page lists "Cụm từ": the full entry's phrases (signed in) first, then phrases holding the word that have an entry of their own on the device (`AppState.phrasesFor`, `DictionaryIndex.phrasesWith`: hifive's words first, then the pack's, which has about 9,600 phrases; those starting with the word first, then the most frequent; one per key, so *look-out* and *look out* are one), up to 16. A chip opens the phrase's entry, or, without one, the sheet to type its meaning; what is added is its own card, the word's page stays, and its chip turns green with a tick. A phrase already in a deck shows the tick too.
- A card's back shows up to three example sentences, one at a time with "1/3" and a tap for the next: its own, then those of the word's full entry if the device kept one (`AppState.cardExamples`). It never asks the server, so reviewing costs no lookups. A card without any example shows no example box.

## Scan

Built on 26 November 2026, iOS only. The camera button in the dictionary's search field (`dict-scan`, shown while the field is empty) reads English text from the camera or a photo and looks a word up without typing it.

- **Reading text:** Apple Vision on the phone (`VNRecognizeTextRequest`, accurate, `en-US`), over the `hifive/scan` channel (`ios/Runner/TextScan.swift`, `lib/core/services/text_scan.dart`). Nothing leaves the phone and nothing is stored: photos are upright JPEGs of at most 2400 px in the temporary folder, removed after an hour. Android has no native side yet, so the button is hidden there.
- **Live camera** (`ScanCameraScreen`, iOS 16 on an A12 or later): VisionKit's data scanner as the platform view `hifive/scan-camera` highlights text as the camera moves. Tapping highlighted text lists its words as chips; tapping one looks it up, and the text is the card's example. The shutter opens the current frame as a photo, and the photo button picks one from the library. The camera stops while a page covers it.
- **Photo** (`ScanPhotoScreen`): every word is marked like a highlighter. Tap a word, or hold and drag across up to six words for a phrase (*give up*); pinch to zoom. Lines join into paragraphs when one starts close below the other and overlaps it, and a word hyphenated across lines is joined back, so the sentence around the word becomes the card's example (cut around the word past 160 characters). When Vision gives every word its whole line's box, each word gets its share of the line by letters.
- **Translating the sentence:** under the picked word's sentence, "Dịch cả câu" puts the whole sentence into Vietnamese (`ScanLookupPanel`, also in the live camera and SQ3R reading; not in the journal, which is the learner's own writing). `AppState.translateSentence` asks the phone first: Apple's Translation framework over `hifive/translate` (`ios/Runner/Translate.swift`, `lib/core/services/translation.dart`; iOS 18+, weak-linked, the first time iOS may ask to download the languages, on the phone and free after that). When the phone can't (older iOS, a download declined: then not asked again until the app restarts), the Worker's `/v1/translate` asks the AI layer's `sentenceTranslation` task, signed in, 30 a day (`translate_usage`); sentences are not stored. A sentence translated once is kept for the run.
- **Meaning** (`ScanLookupPanel`): a panel under the photo with the best three results, the same rows as the search (🔊, [+], undo, "Đã có trong bộ này"), or "Tự nhập" when nothing is found. Cards go to the dictionary's chosen deck and count in its "Đã thêm".
- **Without the live camera** (before iOS 16, older phones): the button opens a menu to take a photo or choose one. When the camera was refused it offers "Chọn ảnh" and "Cho phép dùng camera" (Settings). The camera's purpose string is in `ios/Runner/<lang>.lproj/InfoPlist.strings`.

Vision reads the study language (`speechLocale` for photos, its code for the live camera), so Korean pages are scanned as Korean and their words looked up from their dictionary form. Not built: Android (ML Kit or its own Vision-like service).

## Edge cases

Checked against the prototype on 15 November 2026. "✓" means the prototype handled it after the fixes listed. "Rule" means it is specified above but not yet tested.

| Case | Example | Behaviour | Status |
|---|---|---|---|
| Sense order | *bank* | "ngân hàng" first, "bờ" as its own etymology | ✓ |
| Heteronyms | *lead*, *record* | Separate entries with their own IPA; the card takes the chosen entry's IPA | ✓ |
| Inflection that is also a word | *left*, *saw*, *found* | Both shown; the lemma's part of speech must match | ✓ (*found* "thành lập" has no Vietnamese anywhere → `needsMeaning`) |
| Irregular forms | *went*, *children*, *better* | Link to *go*, *child*, *good/well* | ✓ |
| Case changes meaning | *Polish*, *May*, *US* | Exact case ranks first; both cases shown | Partly (*US* → United States was still missing) |
| Spelling variants | *colour*, *e-mail*, *face-to-face*, *ice-cream* | One entry, variant noted | ✓ |
| Contractions | *I'm*, *don't*, *'re* | Expansion plus the parts | Rule (prototype picked the wrong part of speech) |
| Abbreviations | *a.m.*, *DVD*, *WHO* vs *who* | Dots kept; capitalised abbreviations rank last for lowercase input | Partly |
| Phrasal verbs | *take off*, *give up*, *looked after*, *turn it off* | Found, inflected and with an object | ✓ |
| Phrases without Vietnamese | *find out*, *look forward to* | `needsMeaning` (English definition, type the meaning) | ✓ |
| Idioms with *one's* | *make up my mind* | → *make up one's mind* | ✓ |
| Typos | *recieve*, *beautifull*, *acommodate* | "Có phải…?" with common words only | ✓ |
| Vietnamese input | *con mèo*, *xin lỗi*, *đẹp*, *con meo* | Reverse search; without diacritics only after English fails | ✓ |
| Proper names and brands | *London*, *Hà Nội*, *iPhone*, *COVID* | Kept when en.wikt names them in Vietnamese; else manual | ✓ |
| Offensive senses | *cock*, *bitch*, *damn* | Neutral senses stay; vulgar senses and translations removed | ✓ |
| Invalid input | empty, *123*, *!!!*, a pasted sentence | Nothing / "nhập một từ hoặc cụm từ" | ✓ |
| Words missing everywhere | *cybercafe*, *wornout*, *check-in desk* | Manual entry (12 of 7,799 CEFR-J words) | ✓ |
| IME composing, stale results, autocorrect | Telex "dd" → "đ" | Ignore composing text; cancel old queries; autocorrect off | Rule |
| Pack missing, corrupt or partly downloaded | first launch offline | Curated words + Worker; checksum before swap; never `storageError` | Rule |
| Pack updated | new version | Cards keep their snapshot; ids stable by (word, pos, etym) | Rule |
| Shared and public decks | a deck with dictionary meanings | Carry the attribution line (CC BY-SA) | Rule |
| Same word, different meanings | *bank* (money) and *bank* (river) | One memory today (`wordKey` = lowercase text) | **Decision needed** |
| Interface not in Vietnamese | English, Chinese or Korean UI | No Vietnamese meaning should be shown | **Decision needed** |

## Quality

- **Coverage is solved.** Vietnamese meaning for A1 97%, A2 96%, B1 96%, B2 95%. With `needsMeaning` entries, every A1–B2 word but 12 is found. Of 1,044 English words taken from hifive's own lessons, catalog and listening titles, 1,004 were found. The misses were Vietnamese fragments, brand names and contractions.
- **First-meaning quality is not solved.** In a 60-word A1–B2 sample, judged by the developer's assistant (not a native reviewer), the first meaning was right for about 45 (~75%). The 3 shown meanings were usable for about 54 (~90%). Typical faults:
  - A rare sense first: *note* "âm phù", *company* "đại đội", *evening* "lúc xế bóng".
  - FVDP's dated wording.
  - Row order across parts of speech.

  Automatic sense ordering will not reach "chuẩn" for the words learners meet most.
- **Therefore:**
  - A **reviewed core list**: the A1–B1 words (~5,000), reviewed in a small internal tool that shows the candidate meanings and examples. The reviewer picks or edits 1–3 meanings and confirms the IPA and example.
  - The result goes into the curated layer, which wins over every other source.
  - Start with A1–A2 (~2,600) before release.
- A **"Báo nghĩa sai"** action on the entry card feeds that review queue.
- The 300-word sample is re-scored on every pack version, so changes to the merge rules are measured.

## Licensing and attribution

- **Wiktionary (both editions), Octanove and FrequencyWords** are CC BY-SA 4.0.
  - The pack is adapted material, so the pack itself is published under CC BY-SA 4.0, with credit, a link to the licence and a note that it was changed.
  - The app's code stays separate: it only reads the data file.
  - Not legal advice; check before release.
- **CEFR-J:** cite "The CEFR-J Wordlist Version 1.5, compiled by Yukio Tono, Tokyo University of Foreign Studies".
- **Tatoeba:** CC BY 2.0 FR. Store each sentence's id and author and show them in the entry details.
- **ipa-dict:** MIT; keep its notice.
- **Where credit shows:**
  - A "Nguồn dữ liệu từ điển" page under Information.
  - A source line on each entry.
  - The attribution travels with shared and public decks that contain dictionary text.

## Decisions needed

1. **Sources:** the two Wiktionary editions, ipa-dict, CEFR-J, FrequencyWords and Tatoeba, with the pack under CC BY-SA. Proposed: yes.
2. **One card per word or per sense.** Spaced-repetition advice (minimum information principle) favours one card per sense. hifive's memory is keyed by lowercase text, and changing that touches sync and `docs/memory-plan.md`. Proposed: one card per word with up to 3 meanings now; revisit sense-level memory later.
3. **Explanation language** for English, Chinese and Korean interfaces. Proposed: Vietnamese pack first; other interfaces see the English definition and type their own meaning until an en→zh/ko pack exists (en.wikt has those translations).
4. **Machine translation** as the last fallback (ML Kit). Proposed: not in the first version; decide after looking at how often learners reach manual entry.
5. **Pack delivery:**
   - (a) Download core (~5 MB) on first use of search.
   - (b) Download over Wi-Fi after sign-in.
   - (c) Bundle in the app.

   Proposed: (b), with (a) as the fallback.
6. **Offensive words:** remove offensive senses and translations entirely (proposed), or show them with a label.

## Phases

1. **P0 – pack and report:**
   - The build tool in the repo, the core and full packs, and the quality report.
   - A review of the 300-word sample.
   - The reviewed A1–A2 list started.
2. **P1 – search and add:**
   - Pack download and storage.
   - Lookup flow steps 1–8 and 11.
   - The new add-word sheet, from a deck and from a global search.
   - Tests for every edge case above.
3. **P2 – everywhere:**
   - Worker full-pack lookup (step 9).
   - Lessons and listening open the same entry card and keep the source sentence.
   - `dictionaryMeaning` removed.
4. **P3 – more:**
   - Machine translation if approved.
   - The reviewed list completed to B1.
   - "Báo nghĩa sai".
   - Suggestions of related words.
