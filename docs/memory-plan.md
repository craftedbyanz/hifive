# Vocabulary core plan

Goal: one vocabulary core that every feature uses, so that each word a learner meets anywhere in hifive is tracked until they can use it. It is built on findings from memory research instead of intervals copied from a reference app. Each step lands as its own commits and is reviewed before the next one starts.

Status values: todo, in progress, done.

## Decisions

- **Two sources of words** (12 November 2026): hifive supplies a catalog of words by level, and learners also create, edit and delete their own decks and cards. Both feed the same core.
- The scheduler is FSRS, written in this repo.
- The review log stays the source of truth for schedules, so a new scheduler recomputes every card without a data migration.

## Where we are

- A card has a status (`new`, `learning`, `review`), a due date and an interval. `FlashWord.nextIntervals` (`lib/domain/models/deck.dart`) uses fixed steps (1 min, 6 min, 1 day, 4 days) and fixed multipliers (1.2, 2.5, 3) for every card.
- Each rating is an append-only `review` record, and a card's schedule is that log replayed in time order (`lib/domain/sync/reviews.dart`).
- The only exercise is flip-and-self-rate, and only Flashcard writes reviews. A session is one deck's due cards; there is no daily limit, no cross-deck queue and no reminder.
- Built-in decks are a few samples in `lib/data/content/en/decks.dart`; learner decks and cards are `deck` and `word` records.
- Known faults: no per-card difficulty, a lapse resets the interval to zero, late reviews earn nothing, and "Khó" on a new card marks it as known.

## What knowing a word means

After Nation's model of word knowledge. Each cell is a separate skill; today the app trains one (recognising the meaning).

| | Recognise | Produce |
|---|---|---|
| Form | hear it, read it | pronounce it, spell it |
| Meaning | see the word, know the meaning | have the idea, recall the word |
| Use | understand it in a sentence | use it with the right grammar and collocations |

A word moves through five stages: met, first learned, consolidated, deepened (recognition to production) and used.

## Principles

| Finding | What it means here |
|---|---|
| Spacing effect | Review each word just before it would be forgotten; the gap grows with each success. |
| Retrieval practice | Every review asks before it shows. |
| Desirable difficulty | Exercises move from recognising to producing as a word matures. |
| Successive relearning | A forgotten word returns in the same session until recalled. |
| Pretesting | A new word is guessed from its example before the meaning is shown. |
| Graded hints | First letter, then length, then the example; a hinted answer counts as "Khó". |
| Interleaving, no confusable sets | Mix decks in a session; do not introduce near-synonyms or one closed set (colours, weekdays) together. |
| Sound and context | Every word has audio and at least one example sentence. |
| Objective feedback | Typed answers are graded by the app, not self-rated. |
| Small daily load | A fixed number of new words per day and sessions in legs of about 20. |
| Self-reference | Words the learner saved themselves come first, with the sentence they were found in. |

## The core

Five parts in `lib/domain/vocab/`, with no UI. Features call them through `AppState`.

| Part | Job | Today |
|---|---|---|
| Word store | Each word's data: meaning, phonetic, part of speech, examples, collocations, word family, level | meaning, phonetic, one example |
| Memory profile | Per learner and word: stability, difficulty, lapses and which skills were practised; derived from the log | status and due date |
| Scheduler | When to review (FSRS) | fixed multipliers |
| Exercise picker | How to review, from the word's stage and weakest skill | flip only |
| Review log | Every graded meeting with a word, from any feature | Flashcard only |

### Two sources, one core

| | Catalog (hifive) | Personal (learner) |
|---|---|---|
| Content | Words by CEFR level and topic, written and reviewed by us | Decks and cards the learner makes, and words saved from the dictionary |
| Storage | Shipped as content with fixed ids (bundled first, from R2 after backend plan step 4); never stored as records | `deck` and `word` records, synced |
| Learner can | Start a deck, add single words to a personal deck, hide a word, add a personal note | Create, edit, delete |
| Schedule | `review` records by word id, the same for both | |

Rules:

1. A catalog word is not copied into the learner's data. Only its reviews, a hidden flag and the learner's note are records, so a content fix reaches every learner.
2. Editing a catalog word's own text is not offered. The learner adds a note, or copies the word into a personal deck and edits the copy.
3. The same spelling in the catalog and in a personal deck shares one memory profile, so a word is never studied twice. The personal card's text is what is shown.
4. A catalog deck becomes active when the learner starts it; only active decks feed new words into the daily queue.

### How features use it

| Feature | Role |
|---|---|
| Flashcard | The main review surface: the core supplies the words and the exercise for each. |
| FlowLetter | Spelling practice on due and hard words; a finished word writes a review. |
| Dictionary | Intake: saves a word with the sentence it was found in. |
| Writing, grammar (when unlocked) | The "used" stage: exercises include words being learned, and a correct use is logged. |
| Conversation (when unlocked) | The partner uses, and prompts for, words being learned. |
| Insight | Reads the memory profile. |
| Streak, reminders | Driven by today's due count. |

## Architecture

Decided direction, 13 November 2026: the core runs on the device; the server keeps the log, serves the catalog and does the heavy or shared work later. This follows the offline-first design in `docs/backend-plan.md`.

### Where each job runs

| Job | Runs on | Why |
|---|---|---|
| Track: record every meeting with a word | Device, written as `review` records | Works offline; one append-only log syncs with the existing merge rule (union) |
| Compute: FSRS stability, difficulty, recall now | Device, by replaying the log | Deterministic, instant after each answer, no cost; a few thousand reviews replay in milliseconds |
| Assess: level per word, retention, hard words, weak skills | Device, derived from the profile | Same data, no round trip |
| Remind: words about to be forgotten | Device, local notifications | The device knows the forecast; no push server needed |
| Suggest new words | Device, from the profile, settings and the catalog it has cached | Needs today's load, which only the device knows offline |
| Sync the log between devices | Worker + D1 (exists) | Already built; no change for new review fields |
| Catalog of words by level and topic | Worker static assets + a version manifest (R2 later) | Content changes without an app release; fixed word ids |
| Fit FSRS parameters to one learner | Device first (background isolate), Worker later | Needs about 1,000 reviews; the result is a synced setting |
| Content insight across learners (which words are hard) | Worker, anonymous aggregates, later | Only the server sees many learners |
| AI: examples, mnemonics, grading a learner's sentence | Worker + AI Gateway (backend plan step 5) | Needs a model and per-user quotas |

So steps 1 to 6 below need no backend change. The Worker only checks a record's kind and size, so new optional fields on `review` pass through.

### The review event

Every graded meeting with a word, from any feature, is one `review` record (append-only, id is a UUID v7):

| Field | Today | Added |
|---|---|---|
| `wordId`, `at`, `rating` (0 Học lại, 1 Khó, 2 Tốt, 3 Dễ; -1 reset; -2 snapshot) | yes | |
| `tree` (garden credit) | yes | |
| `word` | | normalized text with the course language, `en:resilient`, so one spelling shares one profile across decks and the catalog |
| `mode` | | `flip`, `choice`, `typing`, `listening`, `cloze`, `spelling`, `sentence` |
| `skill` | | `meaning` (see word, know meaning), `recall` (have meaning, produce word), `form` (spelling or sound), `use` |
| `source` | | `flashcard`, `today`, `focusBreak`, `flowLetter`, `dictionary`, `writing`, `conversation` |
| `ms` | | time to answer |
| `hint` | | hints used before answering |

Old clients ignore the new fields; old records lack them and replay as `flip` / `meaning` / `flashcard`. Ratings from app-graded exercises map as: wrong 0, right after a hint or slowly 1, right 2; the learner may raise a right answer to 3.

### The memory profile

Derived per word key, never stored or synced: stability, difficulty, last review, lapses, recall probability now, level, and per-skill counts. Levels: Mới (no review), Đang học (in learning steps), Đang nhớ (stability under 21 days), Thuộc (21 days or more), Thành thạo (Thuộc and a correct `recall` or `use` in the last 60 days). A local, unsynced cache of the profile may be added if replay ever shows up in startup time; it is rebuilt from the log whenever the log changes.

### Growth of the log

About 100 reviews a day is about 36,000 records a year per learner: small for D1 and SQLite. A new device pulls the log in pages of 500. If that grows slow, a device can write a `snapshot` event per word and the server can drop the older events of that word (a later compaction step, not needed now).

### Screens

| Screen | Purpose |
|---|---|
| Ôn hôm nay (main Home action) | One session: due words lowest recall first, then today's new words, exercises picked per word |
| Deck list | Due and new counts per deck; catalog decks beside the learner's own |
| Word page | Level, next review, recall now, history of meetings, the learner's note |
| Insight trí nhớ | Words per level over time, measured retention, hard words, weak skills, 7-day forecast |
| Lesson settings | New words per day, target retention, exercise types on or off, reminder time |

## Steps

### 1. FSRS scheduler and memory profile - done

13 November 2026. `lib/domain/vocab/`: `fsrs.dart` (FSRS-5 with its published defaults), `scheduler.dart` (`preview` gives the four outcomes and the button labels; learning steps 1 and 6 minutes; a lapse lowers stability instead of zeroing it; same-day reviews use the short-term formula; since 15 November 2026 a card put away for a day or more comes due at 04:00 of the study day it lands on (`dueAfter`, `dayStartHour`), and work before 04:00 counts for the day before, so a word learned in the evening is ready all of its due day and that day's reminder counts it), `memory.dart` (levels Mới, Đang học, Đang nhớ, Thuộc, Thành thạo; recall now; hard words). `FlashWord` carries the derived profile (stability, difficulty, lapses, reviews, first and last review, last recall). `review` events gained `word`, `mode`, `skill`, `source`, `ms` and `hints`; replay groups cards by `wordKey`, so one word in several decks is one memory, and `AppState.rate` updates every copy. Old records replay with the defaults; no record format break and no Worker change. Tests: `test/domain/vocab_test.dart`.

### 2. Daily queue and reminders - done

`today.dart`: due words lowest recall first, new words from saved words, then the learner's decks, then hifive's, up to `newPerDay` (default 10, a synced setting) less those met since the study day began at 04:00 (`studyDayStart`; until 18 November 2026 since midnight, so studying past midnight gave a second day's new words), halved at three times that many due and stopped at six times; legs of 20 with one new word after every two reviews. Home shows "Ôn hôm nay" with the counts above the garden banner and opens it as a flashcard session (`ReviewScreen`, flip and swipe), as every vocabulary session looks, Trí nhớ's "Luyện tập" included (`openTodayReview`); tapping a reminder opens the flashcard session too (`didReceive` in the iOS delegate, `takeReviewTap`, also when the tap launches the app). A word answered wrong, or rated Khó while still in its learning steps (once), comes back at the end of the session, and the progress bar counts a word only once it is answered. A deck's "Ôn tập (N)" takes its due words and only as many of its new words as today still allows (`deckReview`); with none it offers "Ôn tập tất cả". The daily reminder (Profile, Thông báo) is a local notification at the chosen time on each of the coming 30 days, so it keeps coming while the app stays closed: the words due by then (the forecast from now) with the count and an estimate of minutes, or on a day with none a nudge to learn `newPerDay` new words (fewer if the decks hold fewer new words), skipped on a day the learner already studied and when they take no new words or none are left; `ReminderSync` reschedules them after every change and on leaving the app, and the iOS delegate schedules it over the `hifive/screen` channel and shows it as a banner even while hifive is open. Turning it on asks for notification permission and stays off, with a toast pointing to Settings, if it is refused. The switch is synced but permission belongs to the phone, so on a phone that was never asked (installed again, or a second device) `ReminderSync` asks once a run; Profile, Thông báo reads the real permission (`ScreenLock.access`, `notificationStatus` on the channel) when it opens and on return from Settings, shows the switch off with the reason while notifications are off in Settings, and offers "Cho phép" instead of Settings on a phone never asked. `ReviewScreen` times each answer from the card coming up to its rating and stores it as the review's `ms` (since 18 November 2026; earlier reviews have none). "Học lại từ đầu" (`resetSchedule`) writes one reset event per word with its `word` key, so the word starts again in every deck holding it, as it does after a reload. Not done: Android reminders (no native side yet). Not done: confusable words are not yet kept apart (no data for them yet).

### Word notes - done (iOS)

Built on 15 November 2026, reworked on 30 November 2026. With "Từ vựng trên màn hình khóa" on (Notifications), `ReminderSync` schedules silent notes, 5, 10 (default), 15 or 20 a day as the learner chooses (`wordNotesPerDay`), evenly from 08:00 to 21:30 (`planWordNotes`, `lib/domain/vocab/word_notes.dart`): each reads "word  /IPA/  (pos)" over its meaning. A day takes the studied words least likely to be recalled at noon, leaving out any still remembered (recall 0.9 or more that day, as after reviewing it in the morning), then up to three new words: those of the learner's own decks first, then the next new words of today's review. With too few of one kind the room goes to the other; with too few of both a day has fewer notes, never a word the learner already remembers. No word twice a day, and a fresh set the next day while there are enough words. A note never comes within 30 minutes of the daily reminder. Seeing a note is exposure, not recall, so it writes no review. Tapping one opens the word's page. Days scheduled ahead fit iOS's 64 pending notifications beside the review (30) and journal (7) reminders (`WordNotes.daysFor`): three days without them, two at 10 a day with both, one at 20; notes are scheduled again whenever the app goes to the background or its state changes. Android has no native side yet.

Fixed on 30 November 2026: words reviewed that day kept coming back (only words stable for three weeks were left out, and empty slots were filled with any studied word); learners studying hifive's decks got almost no new words (only their own decks counted); and notes stopped after two days without opening the app at any count.

### 3. Exercise picker - retired

Built on 13 November 2026 (choice, typing, cloze and listening exercises in `TodayScreen`) and removed on 15 November 2026 at the product owner's request: every vocabulary session is now the flip card (`ReviewScreen`), with its four ratings and swipes (left Học lại, down Khó, up Tốt, right Dễ). A two-answer version (Đã nhớ / Chưa nhớ) shipped in build 9 and was reverted on 16 November 2026 at the product owner's request. With no graded exercises, Trí nhớ no longer shows skills, and words reach Thành thạo only through earlier recall records.

### 4. Memory insight and the word page - done

`insight.dart` and `MemoryScreen` (from Insight): words per level, retention (known cards answered from memory in 30 days, shown after 10 reviews), a seven-day forecast, accuracy per skill from graded exercises, and hard words. `WordScreen` (from a deck's word rows and the hard words): level, recall now, next review, how long the memory lasts, times forgotten, and every meeting with its skill and rating.

### 5. Catalog - done, deployed

Deployed on 13 November 2026 (Worker version `7343bf0e`). R2 is not enabled on the Cloudflare account, so the catalog ships with the Worker as static assets (`worker/catalog/`, binding `CATALOG`, `run_worker_first`, so only the Worker's routes serve it): `GET /v1/catalog/manifest` (cached an hour) and `GET /v1/catalog/<lang>/<version>.json` (immutable), without sign-in. The starter pack `en/1.json` has three A1 decks of twelve words (family, food, a day). To publish a new pack, add `catalog/en/<n>.json`, point `catalog/manifest.json` at it and `npm run deploy`; never edit a published version. Moving to R2 later needs only `serveCatalog` to read a bucket. The app checks the manifest about once a day once one exists (`AppState.refreshCatalog`), caches the pack in the store's meta and shows its decks as hifive's own, after the learner's in the new-word order. Catalog word ids are fixed, so reviews survive new versions.

Version 2 (`worker/catalog/en/2.json`) adds `listening`: YouTube playlists hifive recommends (id, title, channel, level, description, playlist id, cover video). Version 3 adds each source's `episodes` (video id, hifive's topic title, length in seconds), taken from the playlist page; the REACH A1 playlist has 212 videos and the page lists the first 100, so pack 3 has those 100 (the rest need the YouTube Data API or another page load, not done yet).

`ListeningScreen` shows today's minutes against a 15-minute goal, "Nghe tiếp" (the episode last played, or the next one once it was heard to the end) and the sources with how many episodes were heard. `ListenScreen` plays one episode at a time in YouTube's own embed page (`/embed/<video>`), loaded directly in a web view (`webview_flutter`) with a referrer, through `ListenPlayer` (`YouTubeListenPlayer`; tests pass a stand-in). A script added to the page reports the video element's time, length, state and speed over a JavaScript channel and takes the controls: back or forward five seconds, speed 1×, 0.75×, 0.5×, 1.25×, a seek bar, and saving a word heard (which pauses playback). The episode list below marks the one playing, partial progress and episodes heard; an episode played to the end is ticked and the next one plays. A source without episodes falls back to the whole playlist (`/embed/videoseries`). The `youtube_player_iframe` package showed only a black box on iOS, so it was dropped. `tool/listen_preview.dart` opens the player alone on a simulator and logs its reports. On this Mac's network the simulator must trust the Cloudflare Gateway certificate first (`xcrun simctl keychain <device> add-root-cert`).

Listening is stored as `listen` records, one per video and day (`<video>@<yyyy-mm-dd>`: position, seconds heard, done), saved every 15 seconds heard and when playback stops. Seeking adds nothing to the seconds heard. A day with a minute heard is a study day, for the streak. Words saved while listening go into Saved words, so they come first among today's new words. Subtitles and shadowing need timed transcripts and come later: parked on 30 November 2026 by the product owner, since YouTube's official API gives no timed captions of other people's videos; they wait for a listening source with transcripts. Refreshing the playlists from the YouTube Data API (below) stays parked too.

### Listening, next: playlists from the YouTube Data API

Agreed on 14 November 2026 and parked; not started. Today's episode lists are a one-time snapshot of each playlist page in the catalog pack, so they miss new episodes, stop at the page's first 100 videos (REACH A1 has 212), and need a deploy for every new playlist.

1. **Sources.** The learner-facing team adds a source by pasting a playlist link with its level and a one-line description. It is stored in D1 (`listening_sources`: playlist id, level, description, order, title rule, active).
2. **Fetch.** The Worker reads every video with the YouTube Data API v3: `playlistItems.list` (50 a call, playlist order), then `videos.list` for lengths. It drops deleted and private videos and stores episodes in D1 (`listening_episodes`: playlist id, video id, position, title, seconds, updated). The key is the Worker secret `YOUTUBE_API_KEY`.
3. **Refresh.** A Cron Trigger refreshes every source every 6 hours. A 212-video playlist costs about 10 quota units; the free quota is 10,000 a day.
4. **Titles.** A per-source rule trims YouTube's titles (for REACH: the topic between "Level A1 -" and "- |", in sentence case); a title can be overridden by hand.
5. **App.** `GET /v1/listening` returns the sources with their episodes, cached by the app like the catalog. The screens, `listen` records and progress stay as they are; episode ids are video ids, so progress carries over.
6. **Adding a playlist.** First `npm run playlist:add -- <link> --level A1`, which writes to D1 remotely with no deploy. Later, a hidden "Quản lý nguồn nghe" screen for admin accounts only.

Before step 2: enable YouTube Data API v3 in Google Cloud project `hifive-3371b`, create an API key restricted to it, and run `(cd worker && npx wrangler secret put YOUTUBE_API_KEY)`.

### AI decks

Built on 18 November 2026. New Deck's "Generate Deck" makes a deck about the name typed, 5 to 50 words (the ruler). The app sends the topic, the learner's level and the count to the Worker (`POST /v1/decks/generate`, `worker/src/generate.ts`), which asks Workers AI (`@cf/meta/llama-3.1-8b-instruct-fp8-fast`, on the Free plan's 10,000 Neurons a day shared by every learner, about 20 Neurons a deck) for English words or short phrases, one per line, and keeps only plain words of up to three parts. The model only names words: `AppState.generateDeck` gives each one the meaning, IPA and example of its dictionary entry (hifive's own words first, then the pack) and drops any word without one, so a made-up word or meaning never becomes a card; with no word left it says to try another topic. Each account may make 5 decks a day (UTC), counted in D1 (`ai_usage`, deleted with the account) only when words came back; the sixth gets 429 and the app says to try tomorrow. Offline or with the model down (including the day's free Neurons spent), the sheet stays open and says so. Add Cards with AI is not offered; "Thêm từ" adds words to an existing deck.

Since 2 December 2026 the sheet goes on in steps (`_DeckForm`, `deck_generate_parts.dart`, `deck_tic_tac_toe.dart`): the count rolls digit by digit as the ruler moves (`RollingNumber`); while the words come, a cloud of dots turns ("Đang chọn {n} từ cho bạn…") with "Chờ lâu? Chơi cờ caro", a tic-tac-toe against the device (the learner is X and starts; Dễ plays at random, Trung bình wins or blocks, Khó never loses, `lib/domain/game/tic_tac_toe.dart`; a win throws confetti). When the words are ready mid-game a banner says so and "Tiếp tục" goes on to them. Then **Chọn từ** lists them (word, IPA, meaning), all ticked: the learner unticks what they don't want and adds the rest, and only then is the deck saved and opened (`generateDeck`/`topicDeck` with `add: false` give the draft). Closing the sheet before that saves nothing. The game is the shared `WaitingGame`, which never closes itself: a failure mid-game shows why in a banner and "Tiếp tục" goes back to the form.

The model was told on 2 December 2026 that the topic may be in Vietnamese and to answer in English (or Korean) anyway, with an example answer: given "văn phòng" the 8B model had answered with Vietnamese words, which left no English word and made every Vietnamese topic fail with "Không tìm được từ phù hợp".

### FlowLetter reviews - done

Built on 30 November 2026. FlowLetter's deck picker starts with "Từ cần ôn hôm nay" when learned words are due (`AppState.dueWords`, most overdue first, up to 20). A word spelled right in any game is a review through the core (`AppState.spelled`: mode `spelling`, skill `form`, source `flowLetter`, the time it was on screen as `ms`): Tốt, or Khó after a hint. Only a learned word that is due counts; spelling it earlier is practice and leaves its schedule alone, and a new word waits for its first card. A skipped word writes nothing. The review applies to the live card, also when the game was resumed from its saved copies, and waters the garden under the usual rules. The game's last screen says how many due words were reviewed.

### 6. Later - todo

- Starting and hiding catalog decks, notes on catalog words (new record kinds), browsing the catalog by level and topic.
- Keeping confusable words apart on the same day.
- Decided on 30 November 2026: saving a word from the dictionary writes no review. Saving is not remembering; the word comes first among today's new words and its first review is its first card.
- Fitting FSRS parameters to a learner's log; target retention as a setting.
- AI: example sentences, mnemonics, grading a learner's own sentence (backend plan step 5).

## Open decisions

1. New words per day by default: 10 is proposed.
2. Whether typing exercises are on by default or opt-in.
3. Which level the first catalog covers and who writes it (hand-written, or AI-drafted and reviewed).
