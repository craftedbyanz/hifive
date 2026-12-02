# worker/

The sync API on Cloudflare Workers (TypeScript, D1 `hifive` in APAC, personal Cloudflare account), deployed to `https://hifive-api.hifive-worker.workers.dev`. Deploy with the `deploy-worker` skill.

- A new table or column is a new numbered migration in `migrations/`, never an edit to an applied one. Apply it remotely (`npm run migrate:remote`) before deploying code that needs it.
- Tests use `@cloudflare/vitest-plugin`, which isolates storage per file only, so `test/setup.ts` empties the tables before each test.
- `POST /v1/decks/generate` asks Workers AI (binding `AI`, `src/generate.ts`) for a deck's words, 5 decks per account per UTC day (`ai_usage`). Tests pass their own model to `createHandler` and run with `remoteBindings: false`, so they never reach Cloudflare or spend Neurons.
- `/v1/sync` answers 401 for a bad Firebase ID token and 503 when Google's keys can't be fetched.
- `GET /v1/dictionary/<pair>?key=…` (`src/dictionary.ts`) serves vilex's full dictionary entries from `dictionary_entry`, signed in, 50 keys a call and 2,000 a day per account (`dictionary_usage`). Load a new export with `npx wrangler d1 execute hifive --remote --file …/<version>.sql`. `POST /v1/dictionary/<pair>/misses` collects words learners looked up that the pack lacks (`dictionary_miss`, 100 a day per account); `npm run misses` lists them.
- `POST /v1/journal/review` (`src/journal.ts`) checks a journal entry with Workers AI's Llama 3.3 70B, signed in, 3 a day per account (`journal_usage`).
- `GET /v1/media/dictation/<lang>/<lesson>.<sha12>.m4a` (`src/media.ts`) serves recorded dictation audio from the static assets, signed in. The files (`catalog/dictation/<lang>/audio/`, 2.6 GB) are ignored by git: copy them from vilex's `build/export/dictation-<lang>/audio/` before `wrangler deploy`, or the deploy removes them.
