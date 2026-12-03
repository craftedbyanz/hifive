# Backend plan

Goal: accounts, sync between a learner's devices (for example an iPhone and an iPad) and server-side AI, built on free tiers, while the app stays offline-first. Each step lands as its own commits and is reviewed before the next one starts.

Status values: todo, in progress, done.

## Decisions

- **Offline-first.** The app reads and writes a local SQLite database only. The network is used to sync, to fetch course content and for AI. Without a connection everything except AI keeps working; answers are graded locally by `gradeLocally`.
- **Firebase (Spark plan)** for Authentication (Apple, Google, email), Crashlytics, Analytics, Cloud Messaging and App Check. No Firestore, Cloud Functions or Cloud Storage: Functions and Storage need the Blaze plan, and local SQLite makes Firestore's offline SDK redundant.
- **Cloudflare (Free plan)** for the API: one Worker verifies Firebase ID tokens and App Check tokens, serves `POST /sync` backed by D1, and calls the AI provider through AI Gateway. Course content is versioned JSON on R2. Per-user AI quotas live in a SQLite-backed Durable Object or D1.
- **Free tier failures are hard errors, not bills.** The app already shows "Thử lại" for failed requests; sync simply retries later.
- **Firestore-style per-write billing is avoided:** one sync request carries every changed row.

Free limits checked on 6 November 2026 (Cloudflare from its docs; Firebase from third-party summaries, to confirm on firebase.google.com/pricing): Workers 100,000 requests/day and 10 ms CPU per request; D1 5 million rows read and 100,000 rows written per day, 5 GB; R2 10 GB, free egress; Workers AI 10,000 neurons/day; Firebase Auth about 50,000 monthly active users.

## Local data model

Everything the learner creates is a **record**: `kind`, `id`, a JSON `data` map (null for a deletion), an `hlc` stamp and a `dirty` flag. The server stores the same rows, so sync never needs per-model schema changes.

- **Ids** are UUID v7 (`lib/domain/sync/ids.dart`). Built-in decks keep fixed ids so two devices share them. A saved dictionary word's id comes from its lower-case text, so saving the same word on two devices yields one card.
- **Clock:** a hybrid logical clock (`lib/domain/sync/hlc.dart`) orders writes even when device clocks disagree. Its string form sorts in time order.
- **Merge rule:** for each `(kind, id)` the record with the greater `hlc` wins. The server applies only this rule; everything else is derived on the device.

| Kind | Id | Synced | Merge behaviour |
|---|---|---|---|
| `setting` | setting name | yes | One row per setting, so changes to different settings on two devices both survive. Only settings the learner changed are written, so a new device's defaults never overwrite real values. |
| `session` | session id | yes | Append-only; union. |
| `historyCleared` | `history` | yes | "Xoá lịch sử" stores a time; sessions dated before it are hidden, so a lesson finished offline afterwards on another device stays. |
| `deck` | deck id | yes | Learner-made decks only; built-in decks come from content. Deleting a deck (deck menu → Xóa bộ thẻ, 16 November 2026) writes a deletion for it and each of its `word` records, and stops sharing it; deletion wins over edits. Its reviews stay, so a word added again keeps its memory (`AppState.reviewLog`). |
| `word` | word id | yes | Cards the learner added, with their deck id. |
| `review` | review id | yes | Append-only review log: a rating, a schedule reset or, for migrated data, a state snapshot. A card's schedule is the log replayed in time order, so reviews of one card on two devices both count. |
| `game` | game id | yes | One row per finished game; played count, XP and best score are derived (count, sum, max). |
| `focus` | session id | yes | One row per finished focus session (done, withered or cancelled). Blooming after the break review rewrites the row, so the later stamp wins. Garden trees and study trees are derived, never stored; a study tree's species is the `tree` field on the first review that counted towards it. |
| `listen` | `<video>@<yyyy-mm-dd>` | yes | One row per video and local day: position, seconds heard, done. Rewritten as listening goes on, so the later stamp wins; a video's progress is its latest day, done once any day is done. |
| `share` | deck id | yes | The code of a deck the learner shares by link and whether Explore lists it (`{code, public}`); stopping sharing deletes it. The shared snapshot itself lives in the `shares` table, not in records. |
| `journal` | `<language>@<yyyy-mm-dd>` | yes | One journal entry a language and local day, with its AI review (`docs/journal-plan.md`). Rewritten as the learner types, so the later stamp wins; emptied before any review, it is deleted. |
| `speech` | take id | yes | Append-only; union. One row per scored speaking take (`{at, source, language, text, score, missed, seconds}`, `lib/domain/speech/spoken.dart`): dictation's "Đọc to" (`source: dictation`), shadowing (`shadowing`, with `pace` and `lagMs`) and 4-3-2 rounds (`talk`: `round`, `wpm`, `pauses`, `fillers`, the topic as `text`, no score). Any of them makes the day a study day. The recording itself is never stored or synced (docs/learning-methods-plan.md). |
| `reading` | `<language>:<lesson id>` | yes | A recorded text read with SQ3R: its title and level and each recital (`{at, coverage}`, `lib/domain/reading/reading.dart`). Rewritten whole on each recital, so the later stamp wins. When it is due again is worked out from the recitals; summaries are never stored. |
| `combine` | set id | yes | A sentence-combining set's best score and when it was last done (`{best, at}`, `lib/domain/combining/combining.dart`). Rewritten on each scored check, keeping the best, so the later stamp wins. Answers are never stored. |
| `legacyStats` | device id | yes | Counters from the old JSON blob, added to the derived totals. |
| `firstUse` | device id | yes | When each device was first used; the app shows the earliest. |
| `device` | name | no | Device-only state: sound, haptic and the unfinished game. |

`chatTipSeen` is only ever written as true. Reviews made at the same moment replay in the order of their record stamps.

**Signing out** deletes the account's local records; the next learner starts clean. **Signing in** on a device that has guest records merges them into the account with the rules above.

## Shared decks (Community, step 1)

`POST /v1/shares` (signed in) publishes a snapshot of one of the learner's decks — title, description, icon, language and words, never progress — and returns a six-character code from an alphabet without look-alike characters (no 0/O or 1/I/L). Sharing the same deck again keeps its code and replaces the snapshot. `GET /v1/shares/<code>` reads it without signing in; `DELETE /v1/shares/<code>` stops sharing (owner only). `GET /s/<code>` is the link's web page: the deck's title, size and first words, and the code to enter in the app. Shares are unlisted (nothing lists them) and live in the `shares` table (`migrations/0002_shares.sql`), at most 100 per account and 500 words each. A copy added in the app is an ordinary deck of the learner's own with new ids.

**Explore (Community, step 2).** A shared deck can be public (`public: true` with an `author` name, the learner's profile name): `GET /v1/explore?lang&sort=popular|new&q&offset` lists public decks twenty at a time, most added or newest first, matched on title or description (`migrations/0003_explore.sql` adds the listing columns). Anyone may look; with a token, decks the viewer reported and decks of accounts they blocked are left out. `POST /v1/shares/<code>/adds` counts an add once per account (never the owner's); `POST /v1/shares/<code>/reports` with a reason (`offensive`, `spam`, `wrong`, `copyright`, `other`) records one report per account, and three accounts' reports hide the deck from Explore (it still opens by code); `POST /v1/shares/<code>/block` blocks its owner for the caller; `DELETE /v1/blocks` unblocks everyone. Making a deck public the first time asks the learner to accept the community rules (synced setting `communityRules`). There is no review screen for reported decks yet: they are read and restored in D1 by hand.

**Study groups and classes (Community, steps 3 and 4).** Both are circles (`migrations/0004_circles.sql`: `circles`, `circle_members`, `assignments`) joined by a six-character code, at most 60 members and 20 circles per account. `/v1/circles` lists, makes (`kind`, `name`, `goal` of study days a week) and joins (`/join`); `GET /v1/circles/<id>?from=<monday>` returns the week, the members with the days they studied, and a class's assignments with each member's progress; `PUT` renames (owner); `DELETE …/members/me` leaves (the owner hands it to the earliest member, the last member deletes it) and `DELETE …/members/<member>` removes someone (owner). A class's teacher (its owner) sets one of their shared decks with a due date (`POST …/assignments` with `shareCode` and `due`). Progress is read from the records members already sync, so there is one record of progress: a study day is a local date with a rated review (`review.at`, rating ≥ 0), a lesson (`session.date`) or 60 seconds heard (`listen`); an assignment word is learned once a review names it (`review.word`). Members are shown by an opaque per-circle id and their synced profile `name`, never a uid. A student of a class sees only the teacher, themselves and their own progress.

New assignments (built on 30 November 2026): with no push yet, the app looks for decks set in the learner's classes on launch and when it comes back, at most every 30 minutes (`AppState.checkAssignments`: every class the learner is a student of, its assignments not seen and not finished). Home shows the soonest due as "Bài mới · <class>" under today's review, with "và N bài khác"; a tap opens the class, and opening a class marks what it shows as seen (`sawAssignments`, kept in the store's meta, on this device only). A push notification when a deck is set needs APNs and Firebase Cloud Messaging, not set up yet.

Opening the app from a link (built on 30 November 2026, custom scheme first; universal links later, once Associated Domains is on in the Apple portal): the deck page `/s/<code>` and the circle invite page `/c/<code>` (`invitePage` in `worker/src/circles.ts`: the circle's kind, name and member count, never who is in it) have a "Mở trong hifive" button to `hifive://deck/<code>` or `hifive://circle/<code>`, and still show the code to type. Invites from the app carry the `/c/` link (`CircleRepository.linkFor`). iOS registers the `hifive` scheme (Info.plist, `FlutterDeepLinkingEnabled` off) and `AppLinks` in `AppDelegate.swift`, a scene life-cycle delegate, keeps the last link until Flutter takes it over `hifive/screen` (`takeLink`, `linkOpened`), so a link that launches the app opens once Home is up; other URLs, such as sign-in callbacks, are left to their plugins. Home reads it with `appLinkIn` (`lib/domain/community/app_link.dart`): a deck opens its preview (`ImportDeckSheet`) and then the deck once added; a circle fills its code into `JoinCircleSheet`, and the learner taps to join. Android has no handler yet.

## Deferred

Noted on 10 November 2026 to do later, in this order of need:

1. **Android builds on this Mac.** Cloudflare Gateway re-signs HTTPS with "Gateway CA - Cloudflare Managed G1", which macOS trusts and the Zulu JDK 21 that Gradle uses does not, so Gradle can't download new dependencies (`PKIX path building failed`). Fix by importing that CA into the JDK (`keytool -importcert -cacerts`) or by adding `-Djavax.net.ssl.trustStoreType=KeychainStore` to `org.gradle.jvmargs` in `~/.gradle/gradle.properties`. Until then Android changes can't be verified here.
2. **Real sign-in on a physical iPhone.** Run `scripts/install_iphone.sh` and try Apple, Google and email sign-up. That build also registers the Sign in with Apple capability for the App ID; if Xcode reports a provisioning error, enable it for `com.anznguyen.hifive` in Apple Developer.

3. **Apple Developer Program.** Team `WQ4W9V3W7A` ("Thành An") is a personal team, found on 10 November 2026 when signing failed: it can't have Sign in with Apple, its installs stop working after 7 days, it gets no push notifications (APNs, so no Cloud Messaging) and it can't publish. Sign in with Apple is therefore off: `CODE_SIGN_ENTITLEMENTS` was removed from the Runner target (the `Runner.entitlements` file stays) and the Apple button shows only with `--dart-define=HIFIVE_APPLE_SIGN_IN=true`. After enrolling, set `CODE_SIGN_ENTITLEMENTS = Runner/Runner.entitlements` again and pass that define in `scripts/install_iphone.sh`. Done since team `7GH7MJS7R2`: the Release target signs with `Runner.entitlements`, and on 16 November 2026 (build 13) the Apple button became the default, after builds up to 12 had shipped to TestFlight without it; `--dart-define=HIFIVE_APPLE_SIGN_IN=false` hides it.

### Before release

- Account deletion: built on 15 November 2026 (Edit Profile → Xóa tài khoản). The app confirms twice (an email account types its password; Google and Apple sign in again in their sheet, since Firebase deletes only recently signed-in accounts), then `DELETE /v1/account` removes the server data (`worker/src/account.ts`: records, devices, shared decks with their adds, reports and assignments, the caller's own adds, reports and blocks, and circle memberships, a circle passing to its next member), then the Firebase account, then this device's copy. Still missing: revoking Apple tokens, which needs Apple's OAuth code flow settings in Firebase (Team ID `WQ4W9V3W7A`, Key ID, `.p8` key); Sign in with Apple is off in current builds.
- The official Google "G" logo on the Google button, drawn as vector, per Google's sign-in branding guidelines.
- Play App Signing SHA-1 and SHA-256 registered for the Android app.

## Steps

### 1. Local SQLite store - done

1. Sync primitives in `lib/domain/sync/`: HLC, UUID v7, records, the merge rule and review replay, with tests.
2. `RecordStore` interface in `domain/repositories`, a SQLite implementation in `data/local` and a memory one for tests.
3. `AppState` loads from records and writes only the records a change touches; the first launch converts the `hifive.local.v1` blob and keeps it untouched.

Done with `sqlite3` (latest 3.x) and `path_provider`. Verified by tests for both stores, import, reload and two-device merges, and on the iOS Simulator by importing a seeded blob.

### 2. Firebase Authentication - in progress

Changed on 10 November 2026: an account is required. The app opens on sign-in with auto-playing demos (`lib/features/welcome/`), with no guest mode; a new account then goes through onboarding (name, level, goals), saved as the synced settings `name`, `level`, `goals` and `onboarded`, so a second device signing in waits for its first sync and skips it; local data from before an update merges into the account at sign-in, and signing out returns to sign-in. The first launch therefore needs a network; after sign-in the app works offline.

Done: project `hifive-3371b` on the Spark plan with Email/Password, Google and Apple enabled; iOS and Android apps registered; the debug key's SHA-1 and SHA-256 added; `firebase_core` initialised in `main.dart`. Also done: `AuthService` with Firebase and memory versions; Profile shows the account and opens `SignInScreen` (Apple on iOS, Google, email with sign-up and password reset); signing in records `accountUid` in the store's meta; signing out asks first and keeps every local record until sync exists. Email and password sign-in was removed from the app on 14 November 2026. Still to verify on a physical iPhone and an Android build: real Apple and Google sign-in. Account deletion is built (see Before release). Before the App Store: fill Apple's OAuth code flow settings (Team ID, Key ID, `.p8` key) so account deletion can revoke Apple tokens. Before Google Play: add the Play App Signing SHA fingerprints.


Apple and Google sign-in (email and password was removed on 14 November 2026; the Firebase provider can be turned off in the console once no account uses it); guest use until sign-in; local records merge into the account on sign-in and are deleted on sign-out.

### 3. Sync Worker and D1 - done

Decided on 10 November 2026: the Worker is TypeScript in `worker/` of this repo, so one commit can change both ends of the protocol; D1 holds all server data; signing out deletes local data after pushing pending changes.

**D1 tables** (`worker/migrations/`):

- `users (uid PK, email, created_at, last_seen_at, seq)`: one row per account; `seq` is the account's last change number.
- `devices (uid, device_id, last_sync_at, PK (uid, device_id))`.
- `records (uid, kind, id, data, hlc, seq, PK (uid, kind, id))`: the learning data, with an index on `(uid, seq)`.

**`POST /v1/sync`**, with `Authorization: Bearer <Firebase ID token>`:

```
request:  { deviceId, cursor, records: [{ kind, id, data, hlc }] }   // up to 500
response: { cursor, records: [changed after cursor], hasMore }
```

1. Verify the ID token: RS256 signature against Google's public keys (cached), `aud` and `iss` for `hifive-3371b`, expiry. The uid comes from the token only.
2. Validate: known kinds only, never `device`; size limits on ids, data and the batch; HLC format.
3. In one D1 batch (a transaction): store each record whose HLC is greater than the stored one and give it the account's next `seq`; update `users` and `devices`.
4. Return records with `seq` greater than the cursor, oldest first, at most 500; `hasMore` asks the app to call again.

**App side:** push dirty records, store pulled ones without marking them dirty, clear a dirty flag only if the record didn't change during the request, move the HLC past the latest pulled stamp, and reload `AppState` when something arrived. Sync runs on launch, after sign-in, on returning to or leaving the app, after a lesson (debounced) and every 5 minutes while open. Signing out pushes pending changes (asking first if that fails), deletes local data and resets the app.

**Parts**, one commit each:

- A. Worker, D1 migration and tests that run locally (`vitest` with `@cloudflare/vitest-pool-workers`, which supports vitest 4.x only).
- B. App: store methods for dirty, remote and synced records; `SyncService` with an HTTP version; `AuthService` ID tokens; the sync loop, tested with a Dart fake server that applies the same rules.
- C. App: sync triggers, reloading state, sign-out deletion, sync status on Profile.

Part A done: `worker/` with 28 tests, run by `scripts/check.sh`. Part B done: `RecordStore` gained `dirtyRecords`, `applyRemote`, `markSynced`, `clearRecords` and `deleteMeta`; `SyncService` (`HttpSyncService` over `http`), `AuthService.idToken()` and `Syncer` in `lib/domain/sync/syncer.dart`, which keeps a cursor per account (`syncCursor:<uid>`). `test/sync_fakes.dart` holds a Dart fake of the Worker's rules, and `test/domain/sync_contract_test.dart` fails if the Worker and the app disagree on the synced kinds or the stamp format.

Part C done: `AppState` syncs when it has a `SyncService` and a signed-in learner: after `load()`, right after sign-in (which also pushes guest data), 20 seconds after the last change (`syncDelay`, so a burst costs one request), every 5 minutes, and on leaving the app (`appPaused`); returning (`appResumed`) restarts it. Calls during a sync join it and run once more. Pulls rebuild state through `restore()` and move the clock past the latest stamp. Signing out with sync pushes first (asking again if that fails), deletes local records and the account's cursor, and resets to a fresh install; without sync it keeps local data. Profile shows `Apple · Đã đồng bộ lúc 10:42`. The API address comes from `--dart-define=HIFIVE_API=…`; without it the app stays offline-only.

Part D done on 10 November 2026: D1 `hifive` (APAC, id `37c646f6-…`) migrated and the Worker deployed to `https://hifive-api.hifive-worker.workers.dev`. Wrangler registered the `hifive-worker` subdomain on its own in non-interactive mode; the chosen name was `anznguyen`, which can only be changed in the Cloudflare dashboard (Workers & Pages, Subdomain, Change); after changing it, update `scripts/install_iphone.sh` and CLAUDE.md. Verified end to end with a real Firebase ID token from a temporary email account: 401 without or with a tampered token, push from one device and pull on another, an older stamp losing, device records refused, rows in D1; the test account and its rows were deleted afterwards. Not yet verified: the app syncing on a device, which needs a real sign-in (Deferred item 2).
- D. Deploy to `workers.dev` after `npx wrangler login`, then an end-to-end check with a real Firebase test account through the Auth REST API.

### 4. Course content - done for the word catalog

A manifest lists a content version per language; the app checks it about once a day and caches new content in SQLite. Built and deployed on 13 November 2026 for the word catalog, as Worker static assets because R2 is not enabled on the account: see step 5 in `docs/memory-plan.md`.

### 5. AI on the Worker - todo

Grading, conversation, deck generation and insights through AI Gateway, with per-user quotas. The AI provider is still to be chosen.

Email/password sign-in, account creation and password reset were restored for build 4 (14 November 2026), alongside Apple and Google. App Review uses a separate Firebase email/password account with ordinary app access.
