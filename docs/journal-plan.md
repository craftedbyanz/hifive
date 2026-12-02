# Journal plan

Goal: a learner writes a few sentences a day about their own life in the language they study, and gets feedback on grammar, spelling and naturalness. Writing about oneself is the practice that sticks; the feedback shows what to fix and how a native speaker would say it.

Status: **built on 30 November 2026** (build 17), English; **Korean since 2 December 2026**: an entry belongs to the study language (`<language>@<day>`), Korean learners get the ideas in Korean, and the Worker reviews `ko` entries with the same model and a Korean teacher's prompt.

## Flow

1. **Reminder.** With "Nhắc tôi viết nhật ký" on (Journal screen; off by default), a notification comes every evening at `journalTime` (21:00) for the next 7 days, skipping days already written. Tapping it opens today's entry (`ScreenLock.takeJournalTap`, the iOS delegate's `journal-note-<n>` notifications). The 7 days keep the app under iOS's 64 pending notifications with the review reminders (30) and word notes (20).
2. **Write.** Home menu → Nhật ký shows today's card (an idea for what to write, `promptFor`, the same all day; the streak of days written in a row) and earlier days. The entry screen saves as the learner types (0.5 s after the last key, and on leaving), offline too.
3. **Check.** "Chấm bài" sends the text to the Worker, which asks Workers AI. The answer is kept with the entry: three scores out of 100, the mistakes (what was written, the fix, a note in Vietnamese), a more natural rewrite (selectable, spoken, copyable) and a word of advice. Editing after a check keeps the feedback and says it is of the earlier text; "Chấm lại" checks again.

## Data

- `journal` records, id `<language>@<yyyy-mm-dd>` (local day), synced: `{language, day, text, updatedAt, review?, reviewedText?, earlier?}`, `earlier` the reviews before the current one, each `{text, review}`. Rewritten as the learner types, so the later stamp wins; an entry emptied before any check is deleted. `lib/domain/journal/entry.dart`, `AppState.saveJournal`, `reviewJournal`.
- Settings `journalReminderOn` (bool) and `journalTime` ("HH:mm").

## Server

- `POST /v1/journal/review` with `{language, level, text}` (`worker/src/journal.ts`), signed in. 20 to 2,000 characters.
- Model `@cf/meta/llama-3.3-70b-instruct-fp8-fast`: the 8B model that picks deck words misses too many mistakes. About 50 Neurons a check (measured on 30 November 2026: 250 prompt and 210 answer tokens, 4 s), so the Free plan's 10,000 a day (shared with deck generation) allows roughly 200 checks a day across all learners; beyond that Workers AI fails until the next UTC day, and the app says it couldn't check. Moving to the Workers Paid plan, or to another provider, changes only `journalModel` and the binding.
- 3 checks per account per UTC day (`journal_usage`, migration `0008`); a check the model fails is given back.
- The entry reaches the model only as text to review, inside quotes, with an instruction never to follow what it says. The model hands back `response` already parsed when it is JSON; `replyText` turns it back into text. The reply must be the JSON asked for: scores are clamped, a mistake must quote the entry and change it, at most 20; anything else is a 502.

## By day, and progress

Built on 2 December 2026.

- **The journal page** shows today's card, then a month's calendar (`journal_calendar.dart`): each written day has a dot in the color of its first check's score (green from 80, orange from 50, red below; hollow when never checked), today is filled dark, and the arrows or a swipe move between the first month written and this one. Under it are that month's entries, then **progress** over the last 30 days (`JournalProgress`, `journal_progress.dart`): the average score with its change from the 30 days before, a line through each checked day's score with guides at 50 and 80, the three scores with the mistakes found of each kind, and the days written. Progress is measured on each day's **first** check, the entry as the learner wrote it: checking again after fixing would otherwise raise it. Then the evening reminder.
- **An earlier day opens to read**: the text with its mistakes marked, the feedback, and no check button; the pencil (`journal-edit`) turns it back to writing. Today opens to write.
- **Every check is kept**: "Chấm lại" moves the last review, with the text it was of, to the entry's `earlier` list (at most 9, the first always kept). "Các lần chấm" lists them with time, mistakes and score; an earlier one opens in a sheet with the entry as it was then, marked, and its feedback, without fixes to apply.
- **Checking** (`journal_reviewing.dart`): the entry is read where it was written, a soft violet tint moving sentence by sentence (about 0.9 s each, again until the answer comes) and the sentences read turning lighter, while a line under it says what is being done, one step after another, by a breathing sparkle. The text can't be typed in meanwhile. The answer comes as a score ring that fills while the number counts up (1.1 s), the parts of the feedback rising 12 pt into place one after another (420 ms, 90 ms apart), and the marks coming into the text one by one, 160 ms apart. Under Reduce Motion everything shows at once.

## Marks and saved words

Built on 30 November 2026.

- The entry's field underlines, with a wavy red line on a faint red tint, each mistake of the last review still in the text (`issueSpans` in `lib/domain/journal/issue_spans.dart`: in reading order, then anywhere, then ignoring case; whole words only; the fix itself never reads as the mistake), and says how many under the text. While the keyboard composes (Telex, pinyin) the plain text is drawn. A mistake's card has "Sửa theo gợi ý", which puts its fix in the text in place (`applyFix`); once gone with its fix there, the card says "Đã sửa".
- Every word of the rewrite is tappable: it opens the scan's lookup panel (`ScanLookupPanel`) in a sheet, and a card added there takes the sentence of the rewrite as its example and goes to saved words.

## Later
- Chinese when its course comes.
- Android notifications (the native side doesn't exist yet).

While AI checks an entry (5 to 20 seconds with Llama 3.3 70B), "Chờ lâu? Chơi cờ caro" under the status opens tic-tac-toe in a sheet (`playWhileWaiting`, `lib/widgets/waiting_game.dart`). The feedback appears under the entry behind it; the sheet says "Đã chấm xong bài viết!" or why the check failed (in place of the toast) and closes only on "Tiếp tục" (2 December 2026).
