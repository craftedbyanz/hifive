# Learning methods plan

Goal: each common learner problem gets a proven method inside hifive. Audited on 3 December 2026; work goes one step at a time, and each step is ticked here when it ships (with its commit), so the next session picks up from this file.

| Problem | Method | State on 3 December 2026 |
|---|---|---|
| Words learned, then forgotten | Spaced repetition | Done (~90%) |
| Weak listening | Dictation | Done but for reading aloud (~80%) |
| Pronunciation | Shadowing | Missing; the audio it needs is there |
| Speaking without fluency | 4-3-2 technique | Missing |
| Flat, simple sentences | Sentence combining | Missing |
| Reading without remembering | SQ3R | Missing; no reading at all |

## Audit (3 December 2026)

- **Spaced repetition.** FSRS replayed from `review` events by `wordKey` (`lib/domain/vocab/`, `docs/memory-plan.md`), today's plan with `newPerDay`, 04:00 due times, daily reminders, lock-screen word notes, FlowLetter spelling as a review. Gap: almost every review is the flip card (see the word, recall the meaning). Recall from the meaning (type or say the word) is only FlowLetter.
- **Dictation.** Nghe – Chép (`docs/dictation-plan.md`): 1,958 recorded lessons with real voices (80,725 sentences, 88.6 hours, timed sentence by sentence) and device-voice sentences by level or topic; listen, type, check word by word (`checkDictation`), "Chậm" at 0.75×. Step 4, reading aloud, shows "Sắp ra mắt": the app has no microphone, recording or speech recognition.
- **Shadowing.** Nothing yet. Ready to reuse: the recorded sentences with their start and end, and `ClipPlayer` (`setClip`, speed).
- **4-3-2.** Nothing yet. The Hội thoại mode is a typed, scripted chat (`chat_screen.dart`). Reusable: the focus timer, lesson topics and categories, Workers AI on the Worker with a daily limit (as the journal check).
- **Sentence combining.** Nothing yet. The Viết mode translates Vietnamese sentences into English (260 `Question`s, graded by deterministic comparison with `alternatives`); the journal is free writing checked by AI.
- **SQ3R.** Nothing yet: hifive has no reading texts.

## Shared foundation

Reading aloud, shadowing and 4-3-2 all need the microphone: recording the learner, playing it back, and on-device speech recognition (iOS Speech framework) giving a transcript with word timings. Built once in step 1, used by steps 2 and 3. Needs `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription`, and handles permission refused in Settings the way reminders do. Android has no native side yet.

## Steps

### Step 1: Microphone foundation, through dictation's "Đọc to"

- [ ] Decide: on-device recognition only, or server AI too (see open decisions).
- [ ] Recording and speech recognition as a replaceable service in `lib/core/services/` (a silent stand-in for tests), iOS first.
- [ ] Permission flow: ask on first use, explain when refused, link to Settings.
- [ ] Dictation step 4: read the sentence aloud, score it word by word with the alignment of `checkDictation`, show words missed or misheard, play the learner's recording after the original.
- [ ] Records: what is kept (a score per sentence, never the audio by default) and its record kind and merge rule in `docs/backend-plan.md`.
- [ ] Tests, Simulator run, iPhone run (the Simulator has no real microphone input).

### Step 2: Shadowing on the recorded lessons

- [ ] Plan section in `docs/dictation-plan.md` or its own plan: where it lives (Luyện nghe tab, or a mode of a recorded lesson).
- [ ] Per sentence: listen → speak with it (at the same time, or just after) → hear the learner's voice after the native one → score words, speed and lag.
- [ ] Slow (0.75×) and repeat; a lesson-end summary; counts toward the day's minutes.
- [ ] Tests, iPhone run.

### Step 3: 4-3-2 speaking

- [ ] Topic picker (reuse lesson topics), a short prep screen with key ideas.
- [ ] Three rounds on one topic: 4, 3, then 2 minutes, recorded, with a visible countdown.
- [ ] After each round: words per minute, pauses, filler words (um, uh), from the transcript; the three rounds compared, aiming at more fluency each time.
- [ ] Optional AI feedback on the transcript, limited per day like the journal check.
- [ ] Records and merge rule; counts toward the day's study.
- [ ] Tests, iPhone run.

### Step 4: Sentence combining in Viết

- [ ] Content: sets of 2–4 short sentences per level and topic, with model answers and the pattern each trains (and/but/so, because/although, relative clauses, participles, appositives).
- [ ] Exercise: combine into one sentence; AI grading on the Worker (many right answers), with other good ways shown.
- [ ] Daily limit and offline behaviour (model answers without AI).
- [ ] Tests.

### Step 5: SQ3R reading

- [ ] Decide the source of reading texts and its licence (the recorded lessons' transcripts — news, TED-Ed, short stories — are one option; the owner confirms the licence as for the dictation audio).
- [ ] The five steps: Survey (title, headings, first lines), Question (the learner writes questions), Read (tap a word for the dictionary, save it), Recite (summarise without looking, AI check), Review (comes back with spaced repetition, like words).
- [ ] Tests.

### Later: spaced repetition gap

- [ ] A recall review: the meaning shown, the learner types or says the word (`skill: recall`), feeding the same memory.

## Open decisions

- On-device recognition only (free, offline, simpler scoring) or server AI as well (pronunciation and fluency feedback, costs requests).
- Whether learners' recordings are ever kept or synced (privacy, storage); default: kept on the device for the session only.
- Source and licence of reading texts for SQ3R.
- Order after step 1 if priorities change.

## Progress log

- 3 December 2026: audit done; plan written. Next: step 1.
