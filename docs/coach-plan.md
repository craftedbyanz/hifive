# Study buddy plan

Goal: Home has a friend who watches the learner's day and says what to do next, so nobody opens the app wondering what to study. Home keeps its line "Bạn chưa biết học gì hôm nay?"; its link "Để AI gợi ý cho bạn" (once the coming-soon "Tạo bài học với AI") opens the buddy, after the AI has looked at the day (2 December 2026).

## Flow

1. **Asking** (`CoachSheet`, `lib/features/home/home_coach_sheet.dart`): the link opens a sheet where the AI orb glows with spreading rings while "AI đang phân tích ngày học của bạn…"; four things it looks at slide in one by one, each with a spinner that turns into a tick and what it found (words due or reviewed, listening, the journal, the streak), about 2.6 s in all, then a light haptic and "Đây là gợi ý cho bạn". The findings and the suggestion are worked out on the device at once (`AppState.coachInput`); the analysis is the show of reading them, skipped under Reduce Motion.
2. **The card** (`HomeBuddyCard`, `lib/features/home/home_buddy.dart`), in the sheet after the analysis: the buddy Mầm drawn by `BuddyPainter` (a mint mochi bean wearing half its seed hull, a veined two-leaf sprout with a curl and a pink bud, shiny teal eyes, blushing cheeks, little arms and feet, a sticker outline), and its words in a bubble ("HIFIVE CÙNG BẠN"); under them the day's three tasks (Từ vựng, Nghe, Nhật ký), each ticked green once done and opening its task; then the suggestion's button and "Để sau", which shows the next suggestion.
3. **What it suggests** (`coachDay` in `lib/domain/coach/coach.dart`, `AppState.coach`), decided on the device from the time and the day so far, best first:
   - From 20:00, nothing studied today and a streak to lose: keep the streak (review a few words).
   - In the day: the words due (or new words when nothing is due and none were studied), then listening, then the journal.
   - From 18:00: the journal first ("Một ngày sắp qua rồi…"), its check once written, then words and listening.
   - From 22:00 to 05:00 with work left: rest first ("Muộn rồi, nghỉ ngơi thôi"), the rest after "Để sau".
   - Everything done: a party, no button.
   A task is done when a word was rated today (or nothing is waiting), a minute was listened, the journal was written.
4. **Motion**: the buddy bobs, sways its leaves and hull and blinks once each loop of Home's ambient motion (3.2 s). A new suggestion makes it hop (700 ms, up and back with a squash on landing) while the bubble slides in and its words type out at 26 ms a letter (0.45–1.7 s; the full text is laid out unseen so the bubble keeps its size). Nudging, it waves. A finished day has star eyes, both arms up, the bud in bloom, confetti, and throws eight sparkles (1.1 s). Late at night it is sleepy: eyes shut, leaves folded, a moon and "z"s drifting up. A task's tick pops in (300 ms `easeOutBack`). Under Reduce Motion the words show at once.

## Later

- Phrasing by an AI model (Workers AI) from the same facts, when the quota allows; the suggestions stay decided on the device.
- Tips from the journal's progress (the kind of mistake made most).
- A notification in the buddy's voice in place of the plain reminders.
