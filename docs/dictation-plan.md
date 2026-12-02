# "Nghe – Chép" plan

Goal: dictation practice in four steps per sentence: listen, type what you hear, check and correct, read it aloud. Built on 2 December 2026; reading aloud is shown as coming soon.

## Content

- Lessons of 10 sentences from the installed dictionary pack (`DictionaryIndex.withExamples`, `AppState.dictationLesson`): entries whose example has a Vietnamese translation, 4 to 16 words, in random order, by level (the studied language's: CEFR for English, krdict's for Korean; the learner's own marked) or by one of the 26 topics. "Câu của từ bạn đang học" takes the examples of the learner's words (in their own decks, or started anywhere), without a translation. English has 8,102 such examples (A1 1,372), Korean 52,986.
- The sentence is said by the device's voice in the studied language (`AppState.speak` with a `rate`; slow is 65% of normal).
- Sources considered on 2 December 2026 for recorded voices: VOA Learning English (public domain; needs sentence alignment), Mozilla Common Voice (CC0, uneven recordings), Zeroth-Korean (CC BY 4.0), Kokoro-82M to generate English audio (Apache 2.0). Tatoeba's audio is mostly CC BY-NC-ND (4,515 English sentences with an open licence, 25 Korean). Other dictation sites' audio is not used: they state no licence for it.

## A sentence (`DictationScreen`)

1. **Listen**: played on arrival; the play button replays it, rings spreading from it and bars dancing while it plays; "Chậm" slows it.
2. **Type**: a plain field (no autocorrect). "Gợi ý" shows the first word not yet right as its first letter and a line for each other one (`b___`).
3. **Check & correct** (`checkDictation`): words compared without case or punctuation, aligned by their longest common run, so a missed word doesn't shift the rest: right words green, a misheard one red and struck out with the right word after it, a missed one on an orange line, extra words listed. Korean spacing isn't marked. The accuracy counts up; the Vietnamese meaning shows. "Sửa lại" goes back to the text to fix it; only the first check of a sentence counts for the lesson.
4. **Read aloud**: "Sắp ra mắt" (needs speech recognition, `speech_to_text`, and the iOS microphone and speech permissions).

The lesson ends with the average accuracy in a ring, the sentences right in full, the minutes, and the words misheard as chips that say them.

## Records

The time on each sentence is listening (`AppState.dictated`: a `listen` record under the video id `dictation`), so it counts for the day's listening goal, the streak and the study buddy's "Nghe"; Ôn tập's listening sessions leave it out.

## Later

- Reading aloud with on-device speech recognition, scored word by word.
- Recorded voices (above), as their own categories: stories and news (VOA), conversations, numbers, spelling names.
