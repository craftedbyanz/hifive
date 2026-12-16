# Web plan

How the hifive website is built: the stack, where code lives in the repo, the order of work and the speed budgets. The look is in `docs/web-design-system.md` and `docs/web-design-kit.md`; the screens are on the canvas https://claude.ai/artifact/Ew7gWr31TBFyhwGakNiddM. Decided on 5 December 2026.

## What the web is

- **Signed out:** the landing page (a product showcase) and the public pages (Tính năng, Có gì mới, Hướng dẫn, Góp ý, Đăng nhập). Static, fast, indexed, in Vietnamese, English and Korean.
- **Signed in:** the study app under `/app` (Hôm nay, Ôn tập, Luyện nghe, Đọc – viết, Từ của tôi, Vườn, Tài khoản, ⌘K).
- **The web shows, the backend decides.** The web holds no learning logic: FSRS, schedules, memory levels, today's plan and the garden are worked out by the backend and returned ready to draw. The web keeps only a short queue of answers waiting to be sent. The mobile app follows the same rule once it moves to the new backend (see Backend architecture below).
- **Instant without logic.** A review session loads a batch of due cards, each with its four outcomes already computed (when Học lại, Khó, Tốt and Dễ would bring it back). Grading moves to the next card at once and sends the review in the background; if the network drops, reviews wait in the queue and go when it returns. Other screens are cached by TanStack Query and prefetched on hover.

## Stack

| Area | Choice | Why |
|---|---|---|
| Language and build | TypeScript, Vite | One toolchain for every web package |
| Public pages | Astro 7, static output, View Transitions, islands | Zero JS by default; the landing ships only its small scripts |
| Study app | React 19 with the React Compiler, mounted by Astro under `/app` | Largest ecosystem for rich, animated UI |
| Routing and server data | TanStack Router, TanStack Query | Typed routes, cache, prefetch, optimistic updates |
| Mock API | MSW (Mock Service Worker) | The app talks HTTP from day one; mocks are swapped for the real API later |
| Styling | Tailwind CSS v4 with the kit tokens in `@theme`, plus scoped CSS for demos | Tokens in one place; choreographed demos stay readable |
| Modern CSS | Scroll-driven animations, View Transitions, `@starting-style`, container queries, `:has()` | Effects without JavaScript |
| UI primitives | React Aria, cmdk | Accessible menus, dialogs, ⌘K |
| Motion | CSS for the landing; Motion (motion.dev) for springs, layout and drag in the app; Rive later for Mầm | Light where it can be, physical where it matters |
| Client state | Zustand, only for UI state | Server data lives in TanStack Query |
| Languages | Vietnamese, English, Korean; routes `/`, `/en/`, `/ko/` | Interface language is separate from the study language |
| Fonts | Self-hosted from Fontsource: Hanken Grotesk (variable), Dancing Script, Pangolin, Noto Sans KR, Nanum Pen Script | No third-party font requests |
| Install | PWA (installable, shell cached; no offline study) | |
| Tooling | pnpm workspace, Turborepo, Biome, Vitest, Playwright (visual regression) | |
| Browser extension | WXT, after the app | Reuses `packages/tokens` |
| Hosting | Cloudflare (static assets) | |

Rejected: Next.js (heavier, server components not needed for a static showcase plus a client app), Flutter Web (canvas rendering, poor SEO, no extension), SvelteKit (smaller ecosystem for the app's needs), SQLite WASM and a TypeScript copy of the learning logic (not needed once the backend decides).

## Repository layout

The workspace lives at the repo root, next to the Flutter app, which stays where it is until phase 4.

```
hifive/
  apps/
    web/          Astro + React (phase 1)
    extension/    WXT (after the app)
    mobile/       Flutter, moved here in phase 4
  services/
    api/          the new backend in Go (phase 3)
  contracts/      the API contract: protobuf services (buf, Connect) and JSON test vectors
  packages/       TypeScript only: tokens, ui, i18n, api-client (generated)
  worker/         the current backend, removed in phase 5
  lib/ ios/ android/ test/ tool/   the Flutter app until phase 4
  pnpm-workspace.yaml  turbo.json  package.json
```

Rule: anything new goes straight to its final place; old code moves only when it is rewritten. `worker/` keeps its own npm install and is not part of the pnpm workspace.

## Phases

| Phase | Work | Moves |
|---|---|---|
| 1. Web frontend (now) | Workspace at the root, `apps/web`, `packages/tokens`. The landing and public pages, then the app screens on MSW mocks shaped as "the backend computes, the web shows" | None |
| 2. Backend design | Review `docs/system-design.html`, then write `contracts/`: the services, the sync protocol, JSON test vectors | None |
| 3. Backend rewrite | `services/api` implements the contract; the web swaps MSW for the real API through a generated client | None |
| 4. Mobile on the new backend | Generate the Dart client from the contract in place of the hand-written `http_*.dart`; move Flutter to `apps/mobile` in one commit with its scripts, skills and CLAUDE.md | Flutter |
| 5. Retire the old backend | When every app uses `services/api`, remove `worker/` and point vilex's exports at the new home | `worker/` |

### Backend architecture (decided 16 December 2026)

- **The server is the source of truth.** Every learner's data lives in the backend database, and the backend works out everything derived from it: schedules, memory levels, today's plan, the garden, statistics, streaks, the coach, leaderboards. One place to read, fix, export or delete a learner's data; every device sees the same numbers; an algorithm change (for example FSRS-5 to FSRS-6) ships without an app update.
- **Apps keep a local store to feel fast, not to own data.** The mobile app (and later the web) keeps what the server returned in a local store, shows it at once and refreshes it in the background, so most screens need no request. Writes go to a queue and are sent in the background. A review session downloads a batch of due cards and can run offline; the app grades with a small FSRS step of its own, and the server replays the review log on sync and its result wins.
- **What stays on the device:** reminders and lock-screen word notes until server push exists, the Live Activity, Family Controls, widgets, the camera scan, recording and speech recognition (only scores are sent), and the dictionary pack for offline lookup.
- **A long-running backend, not serverless.** An API server and a background worker (AI calls, leaderboard totals, push, scheduled jobs) next to the database, so it can hold connections, stream changes to a learner's other devices and run jobs without per-request CPU limits.
- **Go and Connect (decided 16 December 2026).** One language, Go, for the API server and the worker; RPC with protobuf and connect-go (gRPC for the app, gRPC-Web or Connect for the web) in place of OpenAPI. Self-built Kubernetes with HA Postgres, as a learning project that also runs the product. The full design, with the estimates, the API, the data model and the infrastructure, is `docs/system-design.html`, open for review before any backend code is written.

## Phase 1 order

1. Workspace, `apps/web`, tokens and fonts.
2. Landing (all 14 sections of `docs/web-design-kit.md` §5) in three languages.
3. Đăng nhập, then the public pages. Done: Đăng nhập, Tính năng, Có gì mới, Hướng dẫn, Góp ý (each page in `apps/web/src/components/pages/`, routed once for all three languages from `src/pages/[...lang]/` with `langPaths`). Still open: Điều khoản, Quyền riêng tư and Xoá tài khoản, which need the real legal text first. Until the backend exists, sign-in links to `/app`, the QR is a demo, and Góp ý only shows its tick.
4. The app shell (nav, ⌘K, language, sync dot) and Hôm nay on mocks.
5. Ôn tập, Luyện nghe, Đọc – viết, Từ của tôi, Vườn, Tài khoản.
6. PWA, Playwright visual tests against the canvas boards.

## Budgets

| Measure | Budget |
|---|---|
| Landing LCP on 4G | under 1.5 s |
| Landing JavaScript | under 60 KB gzipped |
| Lighthouse (landing) | 98 or more in every category |
| App INP | under 100 ms |
| Animation | 60/120 fps: animate `transform`, `opacity` and `filter` only |
| Reduced motion | Every loop stops on its final, readable frame |

## Commands

```sh
pnpm install          # once, at the repo root
pnpm dev              # the website on http://localhost:4321
pnpm build            # static build into apps/web/dist
pnpm check            # type check and lint every web package
```
