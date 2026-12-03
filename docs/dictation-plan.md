# "Nghe – Chép" plan

Goal: dictation practice in four steps per sentence: listen, type what you hear, check and correct, read it aloud. Built on 2 December 2026; reading aloud added on 3 December 2026 (docs/learning-methods-plan.md, step 1).

## Content

- Lessons of 10 sentences from the installed dictionary pack (`DictionaryIndex.withExamples`, `AppState.dictationLesson`): entries whose example has a Vietnamese translation, 4 to 16 words, in random order, by level (the studied language's: CEFR for English, krdict's for Korean; the learner's own marked) or by one of the 26 topics. "Câu của từ bạn đang học" takes the examples of the learner's words (in their own decks, or started anywhere), without a translation. English has 8,102 such examples (A1 1,372), Korean 52,986.
- The sentence is said by the device's voice in the studied language (`AppState.speak` with a `rate`; slow is 65% of normal).
- Sources considered on 2 December 2026 for recorded voices: VOA Learning English (public domain; needs sentence alignment), Mozilla Common Voice (CC0, uneven recordings), Zeroth-Korean (CC BY 4.0), Kokoro-82M to generate English audio (Apache 2.0). Tatoeba's audio is mostly CC BY-NC-ND (4,515 English sentences with an open licence, 25 Korean). The recorded lessons below come from the owner's own asset collection (dailydictation.com exercises); the owner decided to use them on 2 December 2026 and handles their licensing.

## Where it lives

"Luyện nghe" has two tabs under today's minutes (`ListeningScreen`, `AppState.listenTab`, kept on the device): **Nghe hiểu**, whole podcast episodes and videos for the gist (Nghe tiếp, Nguồn nghe), and **Nghe – Chép** (`DictationHome`): its line of steps, **Học tiếp** (the recorded lesson last left halfway, `AppState.recordedLast`), the recorded courses (real voices), then **Câu ngắn · giọng máy**, the dictionary's sentences by level, the learner's own words and by topic. Before 2 December 2026 Nghe – Chép was a card between today's minutes and the sources, which read as one list.

## Recorded lessons

Real voices, above the short sentences in the "Nghe – Chép" tab (`RecordedCourses`, `lib/features/listening/dictation_recorded_screen.dart`, `lib/domain/dictation/recorded.dart`). Built by vilex's `python3 -m vilex dictation en --version <n>` (`../vilex/docs/plan.md`, step 10) from `../asset/en/chep-ct`: 1,958 lessons in 12 courses (conversations, short stories, stories for kids, numbers and letters, spelling names, news, TOEIC, IELTS, TOEFL, medical English, TED-Ed, YouTube), 80,725 sentences, 88.6 hours.

- **Text pack, downloaded whole.** `dictation/en/<n>.sqlite.gz` (about 3 MB) is in the Worker's catalog and named by the manifest's `dictation.en`. The app downloads it when the home opens and checks it about once a day like the dictionary (`AppState.refreshRecorded`, `HttpRecordedPacks`), checks its SHA-256 and keeps it as `dictation-en.db` (`SqliteRecordedStore`). Courses, sections, lessons (level, length, sentences) and every sentence with its start and end are on the device, so browsing works offline.
- **Audio, downloaded per lesson.** Opening a lesson downloads its AAC file (64 kbps mono; about 1 MB for most, 20.5 MB at most) from `GET /v1/media/dictation/en/<lesson>.<sha12>.m4a`, signed in (`worker/src/media.ts`), with its progress shown, checks its size and SHA-256, and keeps it in `dictation-audio/`. A name carries the content hash, so a file never changes once published. Past 300 MB the least recently played files go; the course page's download button deletes them all. Offline, the lesson offers "Thử lại". A lesson of 5 MB or more also offers tic-tac-toe while it downloads (`WaitingGame`); the lesson, and its first sentence, start only when the learner leaves the game with "Tiếp tục".
- **Playing.** Each sentence plays its stretch of the file (`ClipPlayer`, just_audio with `setClip`); "Chậm" plays it at 0.75×. The audio session plays with the Silent switch on and ducks other audio, as the device's voice does.
- **Progress.** The next sentence of each lesson and its best accuracy are kept on the device (`store.meta` `dictationProgress:<lang>`, not synced): a lesson opens where it was left, and the course page shows `5/12`, the best score, or whether the audio is downloaded. Levels filter a course's lessons.
- **Hosting.** The audio ships as Worker static assets in `worker/catalog/dictation/en/audio/`, which git ignores (2.6 GB): copy it from vilex's `build/export/dictation-en/audio/` before deploying, or the deploy drops it. Wrangler uploads only new files. R2 was not enabled on the account on 2 December 2026; moving the audio to an R2 bucket later changes only `src/media.ts`.

## A sentence (`DictationScreen`)

1. **Listen**: played on arrival; the play button replays it, rings spreading from it and bars dancing while it plays; "Chậm" slows it.
2. **Type**: a plain field (no autocorrect). "Gợi ý" shows the first word not yet right as its first letter and a line for each other one (`b___`).
3. **Check & correct** (`checkDictation`): words compared without case or punctuation, aligned by their longest common run, so a missed word doesn't shift the rest: right words green, a misheard one red and struck out with the right word after it, a missed one on an orange line, extra words listed. Korean spacing isn't marked. The accuracy counts up; the Vietnamese meaning shows. "Sửa lại" goes back to the text to fix it; only the first check of a sentence counts for the lesson.
4. **Read aloud** (`dictation_read_aloud.dart`): the learner taps the microphone, reads the sentence, and taps stop. The phone recognises it (`SpeechService`, `ios/Runner/Speech.swift`, on the device when it can), and `checkSpoken` marks each word as typing is marked (small numbers heard as digits count as words). "Nghe giọng bản xứ rồi giọng bạn" plays the original, then the take. Microphone and speech recognition are asked on first use; refused, the card explains and opens Settings. The take is a temporary file deleted at the next take or sentence; only a `speech` record (score, words missed) is kept. Android shows "Sắp ra mắt".

The lesson ends with the average accuracy in a ring, the sentences right in full, the minutes, and the words misheard as chips that say them.

## Records

**Nói theo (shadowing)**: the recorded lessons' list switches between "Nghe – Chép" and "Nói theo". Shadowing shows each sentence and its meaning, plays it, and records the learner saying it along with the voice (echo cancelled) or just after; the take is scored word by word, with its pace against the original and its lag, and stored as a `speech` record (`source: shadowing`). It starts from the first sentence and doesn't move the lesson's dictation progress.

The time on each sentence is listening (`AppState.dictated`: a `listen` record under the video id `dictation`), so it counts for the day's listening goal, the streak and the study buddy's "Nghe"; Ôn tập's listening sessions leave it out.

## Later

- Sync recorded lessons' progress across devices (a record kind and merge rule in `docs/backend-plan.md`).
- The 31 YouTube lessons with a transcript but no audio.
