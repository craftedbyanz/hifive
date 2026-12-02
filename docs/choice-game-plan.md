# "Chọn từ" plan

Goal: a quick vocabulary game: the learner sees a Vietnamese meaning and picks the word of the studied language among four. Built on 2 December 2026 from the proposal the owner approved.

## Flow

1. **Start**: Trò chơi (the FlowLetter home) → "Chọn từ" opens `ChoiceSetupSheet`: the timer on or off (10 seconds a question; off is "thư thả"), then where the words come from: today's due words, one of the learner's decks, or a dictionary topic (`AppState.topicWords`: words on it for the learner's level, as cards in no deck).
2. **A round** (`ChoiceScreen`): up to 10 questions (`AppState.choiceQuestions`). The top bar has close (asks first once something was answered), progress, the streak's flame from two right in a row, and the score, the points of a right answer floating up from it. Under it the timer ring (white, then orange from 40% left, red from 20%). The question card shows the meaning (first two) and the part of speech; "Gợi ý (−5)" shows the word's example with the word blanked out, when it has one. Then the four answers, each with its pronunciation (IPA, or for Korean `[학꾜] hakgyo`).
3. **Answering**: right, the answer turns green, hops and the word is spoken; wrong (or time up), the pick turns red, shakes and shows what the chosen word means ("= ghế dài"), the right one turns green, the others fade. The next question slides in after 0.9 s (1.8 s after a miss).
4. **The result**: up to three stars popping in (3 from 90% right, 2 from 70%, 1 from 40%), a title, the score counting up, "n/10 câu đúng", the XP (the score), the best or "Kỷ lục mới!", the due words reviewed, the words missed with speak and "Lưu" (to saved words, for a word no deck holds), "Chơi lại các từ sai" and "Chơi ván mới".

## Rules

- **Other answers** (`pickDistractors`): from the dictionary pack, words of the same part of speech nearest in frequency rank (`DictionaryIndex.similar`), then hifive's own words and the round's; never the same word, never one whose Vietnamese meaning overlaps the asked word's (so one answer is right); the 12 most alike are shuffled. A word without three is left out of the round. Works for every studied language with a pack.
- **Points** (`choicePoints`): 10 for a right answer, +5 within 1.5 s, +3 within 3 s, +1 within 5 s; ×1.5 from the third right in a row, ×2 from the fifth; −5 with the hint; 0 when wrong.
- **Memory** (`AppState.choseWord`): like FlowLetter, only a learned word that is due gets a review: mode `choice`, skill `recall` (meaning shown, word chosen), source `choiceGame`; Tốt when right within 5 s without the hint, Khó when slower or hinted, Học lại when wrong or out of time. Other words are practice.
- **Scores**: a `game` record with `game: choice`; it adds to games played and XP, its best (`AppState.choiceBest`) is apart from FlowLetter's.

## Later

- Reverse (the word shown, the Vietnamese meaning chosen) and listening (the word heard) modes.
- A class leaderboard (Community).
- The study buddy suggesting a round when words are due.
