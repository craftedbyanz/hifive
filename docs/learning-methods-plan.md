# Learning methods plan

Goal: each common learner problem gets a proven method inside hifive. Audited on 3 December 2026; work goes one step at a time, and each step is ticked here when it ships (with its commit), so the next session picks up from this file.

| Problem | Method | State on 3 December 2026 (end of day) |
|---|---|---|
| Words learned, then forgotten | Spaced repetition | Done: flip cards, plus Nhớ lại từ (recall by typing, step 6) |
| Weak listening | Dictation | Done: Nghe – Chép with Đọc to (step 1) |
| Pronunciation | Shadowing | Done: Nói theo on the recorded lessons (step 2) |
| Speaking without fluency | 4-3-2 technique | Done: Luyện nói with AI feedback (step 3) |
| Flat, simple sentences | Sentence combining | Done: Ghép câu in Viết (step 4) |
| Reading without remembering | SQ3R | Done: Đọc hiểu (step 5) |

All in TestFlight build 28; none yet tried on a real iPhone. The audit below is the state before the work.

## Audit (3 December 2026)

- **Spaced repetition.** FSRS replayed from `review` events by `wordKey` (`lib/domain/vocab/`, `docs/memory-plan.md`), today's plan with `newPerDay`, 04:00 due times, daily reminders, lock-screen word notes, FlowLetter spelling as a review. Gap: almost every review is the flip card (see the word, recall the meaning). Recall from the meaning (type or say the word) is only FlowLetter.
- **Dictation.** Nghe – Chép (`docs/dictation-plan.md`): 1,958 recorded lessons with real voices (80,725 sentences, 88.6 hours, timed sentence by sentence) and device-voice sentences by level or topic; listen, type, check word by word (`checkDictation`), "Chậm" at 0.75×. Step 4, reading aloud, shows "Sắp ra mắt": the app has no microphone, recording or speech recognition.
- **Shadowing.** Nothing yet. Ready to reuse: the recorded sentences with their start and end, and `ClipPlayer` (`setClip`, speed).
- **4-3-2.** Nothing yet. The Hội thoại mode is a typed, scripted chat (`chat_screen.dart`). Reusable: the focus timer, lesson topics and categories, Workers AI on the Worker with a daily limit (as the journal check).
- **Sentence combining.** Nothing yet. The Viết mode translates Vietnamese sentences into English (260 `Question`s, graded by deterministic comparison with `alternatives`); the journal is free writing checked by AI.
- **SQ3R.** Đọc hiểu reads the recorded lessons' transcripts (step 5).

## AI providers (decided 3 December 2026)

Every AI feature goes through one provider-neutral layer, so the model behind it can change from Cloudflare Workers AI to Claude (Anthropic API) or OpenAI by configuration, without touching the features. The app never knows which provider answers: it calls hifive's Worker endpoints through its repositories, as today.

Today: `worker/src/generate.ts` (deck words, Llama 3.1 8B) and `worker/src/journal.ts` (journal review, Llama 3.3 70B) each name a Workers AI model; `index.ts` builds a `WordModel` from `env.AI` (`workersAi`, `replyText`) and tests pass their own.

Structure in `worker/src/ai/`:

```
ai/
  provider.ts        AiProvider interface, AiTask, AiRequest/AiReply, AiError
  tasks.ts           each task's default model per provider and token budget
  registry.ts        aiFor(env): the configured provider, with task overrides
  providers/
    workers-ai.ts    env.AI binding (today's behaviour, replyText moves here)
    anthropic.ts     Messages API over fetch, key in a Worker secret
    openai.ts        Chat Completions API over fetch, key in a Worker secret
  fake.ts            scripted answers for tests
```

- **Interface.** `AiProvider.complete({ task, system, messages, maxTokens, json })` returns the reply's text, or throws `AiError` (unavailable, rate limited, refused, bad reply). Features pass a task, never a model name.
- **Tasks.** `deckWords`, `journalReview`, then `readAloud`/`shadowing` feedback if any, `speakingFeedback` (4-3-2), `sentenceCombining`, `readingRecall` (SQ3R). Each has its model per provider in `tasks.ts`: a small fast model for deck words, a stronger one for judging writing and speech.
- **Configuration.** `AI_PROVIDER` (`workers-ai` default, `anthropic`, `openai`) in `wrangler.jsonc` vars; optional `AI_MODEL_<TASK>` to override one task; keys only as secrets (`npx wrangler secret put ANTHROPIC_API_KEY`, `OPENAI_API_KEY`), never in git or the app. A provider without its key falls back to Workers AI.
- **Features keep their own logic.** Prompts, the JSON shape asked for, validation of what comes back (clamping scores, quotes that must exist in the learner's text), and per-account daily limits stay in each feature's module (`journal.ts`, later `speaking.ts`, `combining.ts`, `reading.ts`). The provider only carries text.
- **Limits and cost.** Each feature keeps its own daily limit table as today (`ai_usage`, `journal_usage`); usage can be logged per task and provider to compare cost.
- **Tests.** Handlers take a provider factory (as `createHandler` takes a model today); `fake.ts` answers by task. Provider modules have their own tests against recorded HTTP bodies, never the real APIs.
- **App side, the same idea.** Speech is an interface in `lib/core/services/` (`SpeechService`: record, transcribe with word timings, stop) with an iOS on-device implementation and a silent stand-in for tests; a server transcriber (for example OpenAI's) could be added behind it later. Features use `AppState` methods, never a plugin directly.

Decision: speech is recognised and scored word by word on the device (free, works offline); feedback in words (fluency comments, sentence combining, SQ3R summaries) comes from the Worker's AI layer above, limited per day.

## Shared foundation

Reading aloud, shadowing and 4-3-2 all need the microphone: recording the learner, playing it back, and on-device speech recognition (iOS Speech framework) giving a transcript with word timings. Built once in step 1, used by steps 2 and 3.

Recordings (decided 3 December 2026): a recording lives only in memory or a temporary file for the session (to hear it after the native voice, and to compare 4-3-2's rounds), then is deleted. What is kept and synced is text and numbers: scores, words per minute, pauses, words misheard, enough to chart progress. Audio is never uploaded or synced, so speech needs no server storage and the App Store privacy answers stay simple. No recording is ever kept, not even on the device (decided 3 December 2026). Needs `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription`, and handles permission refused in Settings the way reminders do. Android has no native side yet.

## Steps

### Step 0: AI provider layer on the Worker

- [x] `worker/src/ai/` as above: interface, tasks, registry, the Workers AI provider and a fake.
- [x] Move deck words and journal review onto it with no change in behaviour (same models, same limits); `createHandler` takes a provider factory.
- [x] Anthropic (through `@anthropic-ai/sdk`, `claude-opus-5-5` by default with the server-side default fallback; effort low for deck words, medium for judging) and OpenAI (Chat Completions over fetch, model from `OPENAI_MODEL`) providers, chosen by `AI_PROVIDER`, keys as Worker secrets, Workers AI without a key or when the provider is down; tests with recorded bodies (`worker/test/ai.test.ts`).
- [x] `worker/CLAUDE.md` and the `deploy-worker` skill: how to switch provider and set keys.
- [x] `npm test`, deploy, smoke-check.

### Step 1: Microphone foundation, through dictation's "Đọc to"

- [x] Decide: on-device recognition and scoring; feedback in words from the Worker's AI layer (3 December 2026).
- [x] `SpeechService` in `lib/core/services/speech.dart` (record, transcribe with word timings, loudness, interruptions), iOS implementation `ios/Runner/Speech.swift` (AVAudioEngine to a temporary AAC file, SFSpeechRecognizer on the device when it can, optional echo cancellation for shadowing), `SilentSpeech` for tests.
- [x] Permission flow: ask on first use, explain when refused, link to Settings (rechecked on return).
- [x] Dictation step 4: read the sentence aloud, score it word by word with the alignment of `checkDictation` (`checkSpoken`), show words missed or misheard, play the learner's recording after the original.
- [x] Records: `speech` (one per scored take: score, words missed, seconds, `source`), append-only, in `docs/backend-plan.md` and the Worker's synced kinds; the take is deleted at the next take or sentence.
- [ ] Tests (done: `read_aloud_test`, `spoken_test`, `spoken_state_test`), Simulator build (done), iPhone run.

### Step 2: Shadowing on the recorded lessons

- [x] Where it lives: a mode of the recorded lessons. A course's lesson list has "Nghe – Chép | Nói theo"; Nói theo opens the lesson in `DictationScreen(shadowing: true)` (section in `docs/dictation-plan.md`).
- [x] Per sentence: the text and meaning shown, listen → speak with it ("Nói cùng lúc": the sentence plays as recording starts, with the phone's echo cancellation; or "Nghe xong rồi nói") → hear the learner's voice after the native one → words scored (`checkSpoken`), pace and lag from the recognised words' times (`paceOf`), kept as `speech` records with `source: shadowing`.
- [x] Slow (0.75×) and repeat; a lesson-end summary; counts toward the day's minutes; dictation's place in the lesson is left alone.
- [ ] Tests (done: `dictation_recorded_test`, `spoken_test`), iPhone run.

### Step 3: 4-3-2 speaking

- [x] Topic picker (12 English topics with ideas, `lib/domain/speaking/speaking.dart`; Korean shows "Sắp ra mắt"), the ideas shown before round 1. Home's Chế độ học tập → Luyện nói (`lib/features/speaking/`).
- [x] Three rounds on one topic: 4, 3, then 2 minutes, recorded, with a countdown ring; "Xong sớm" ends a round early; a call cuts the round off and it starts again.
- [x] After each round: words per minute, pauses of a second or more, filler words (`roundStats`), with the change from round 1; at the end the three side by side, each to hear again.
- [x] Optional AI feedback on the transcripts (`POST /v1/speaking/feedback`, `worker/src/speaking.ts`, task `speakingFeedback`, 3 a day, `speaking_usage`; app `SpeakingCoach`, `HttpSpeakingCoach`). Transcripts are sent as text only and not stored.
- [x] Records: a `speech` record per round (`source: talk`, round, wpm, pauses, fillers; no transcript, no audio). Any `speech` record makes the day a study day (`studyDays`).
- [ ] Tests (done: `talk_test`, `speaking_test`, `http_speaking_coach_test`, Worker `speaking.test.ts`), iPhone run. Note: phones without on-device recognition use Apple's server recognition, which may stop transcribing after about a minute.

### Step 4: Sentence combining in Viết

- [x] Content: 25 English sets, A1–B2, of 2–4 short sentences with model answers and the pattern each trains (`lib/domain/combining/combining.dart`; Korean shows "Sắp ra mắt").
- [x] Exercise: Viết → "Ghép câu" card → sets by level → combine into one sentence. A model answer (ignoring case and punctuation) is right on the phone; any other is graded by AI (`POST /v1/combining/check`, `worker/src/combining.ts`, task `sentenceCombining`), with the corrected sentence, a note and other good ways.
- [x] 30 AI checks a day (`combining_usage`); offline or past the limit, the model answers are shown and nothing is scored. Each set's best is a `combine` record (last write wins), and a set done makes the day a study day.
- [x] Tests (`combining_test` for the domain and the screens, Worker `combining.test.ts`).

### Step 5: SQ3R reading

- [x] Source: the transcripts of the recorded lessons in the prose courses (`readingCourses`: short stories, stories for kids, news, TED-Ed), read from the dictation text pack on the device; no audio needed. The owner chose them, as for the dictation audio.
- [x] The five steps (`lib/features/reading/`, `lib/domain/reading/`): Survey (title, level, length, opening lines), Question (1–3 of the learner's own), Read (paragraphs; a tapped word opens the dictionary lookup with save), Recite (a summary from memory, checked by the Worker's `/v1/reading/recall`, `readingRecall` task, 10 a day, migration 0012; offline or past the limit the text shows to compare), Review (due 1, 3, 7, 14, then every 30 days after each recital, worked out from the recitals, never stored).
- [x] `reading` records (`<language>:<lesson>`, the text's title and level and each recital `{at, coverage}`); recitals count as study days.
- [x] Tests (`test/domain/reading/`, `test/features/reading/`, Worker `reading.test.ts`).

### Step 6: recall review

- [x] "Nhớ lại từ" from Trí nhớ (`RecallScreen`, `lib/domain/vocab/recall.dart`): the Vietnamese meaning and the example with the word blanked; the learner types the word (letter hints, "Không nhớ"). Right is Tốt, right after a hint Khó, wrong or given up Học lại; a missed word comes back once. A due word's answer is a review (`AppState.recalled`, `mode: typing`, `skill: recall`, `source: recall`) feeding the same memory; with nothing due it offers the words coming due soonest as practice, which changes no schedule. Typed only; saying the word may come later.
- [x] Tests (`test/domain/recall_test.dart`, `test/state/recall_state_test.dart`, `test/features/flashcards/recall_test.dart`).

## Open decisions

- Order after step 1 if priorities change.

## Progress log

- 3 December 2026: audit done; plan written.
- 3 December 2026: order of steps confirmed by the owner; AI goes through a provider layer that can switch between Workers AI, Claude and OpenAI (step 0 added); speech scored on the device. Next: step 0.
- 3 December 2026: recordings are kept for the session only, never uploaded or synced; only scores and numbers are stored.
- 3 December 2026: step 0 shipped (Worker version 7498eeac). Step 1 built: speech service, Đọc to in dictation, `speech` records (Worker 3ab43e58 accepts them); the iPhone install failed ("Attempted to install a Beta profile without the proper entitlement"), so the iPhone run waits for the owner.
- 3 December 2026: step 2 built: Nói theo on the recorded lessons; awaiting an iPhone run.
- 3 December 2026: step 3 built: 4-3-2 under Home menu → Luyện nói, with AI feedback (migration 0010); awaiting an iPhone run.
- 3 December 2026: step 4 built: Ghép câu in Viết, AI checks (migration 0011, Worker 1ece1238). Step 5 waits for the owner's choice of reading texts.
- 3 December 2026: the daily listening goal raised to 30 minutes. Step 5 built: Đọc hiểu (SQ3R) from the recorded transcripts, chosen by the owner (migration 0012). Steps 1–5 still wait for a run on the iPhone.
- 3 December 2026: the owner decided no recording is kept, not even on the device; the kept-samples idea is dropped. The recall review is next.
- 3 December 2026: step 6, the recall review (Nhớ lại từ), built.
- 3 December 2026: the practices moved onto Home's Chế độ học tập cards (Luyện nghe, Nói theo, Luyện nói, Đọc hiểu, Ghép câu) in place of the three simulated modes; Ghép câu had no way in until then. The Home menu lost Vườn, Luyện nghe, Luyện nói and Đọc hiểu.
