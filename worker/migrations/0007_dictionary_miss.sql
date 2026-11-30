-- Words learners looked up that the dictionary pack didn't have
-- (docs/dictionary-plan.md, "Missing words"), so the next pack can add them.
-- One row per pair, query and account: `days` counts the UTC days that
-- account missed it, `version` is the newest pack it was missing from.
CREATE TABLE dictionary_miss (
  pair TEXT NOT NULL,
  query TEXT NOT NULL,
  uid TEXT NOT NULL,
  version INTEGER NOT NULL,
  first_day TEXT NOT NULL,
  last_day TEXT NOT NULL,
  days INTEGER NOT NULL DEFAULT 1,
  PRIMARY KEY (pair, query, uid)
);

-- Account deletion and the per-day allowance look rows up by account.
CREATE INDEX dictionary_miss_uid ON dictionary_miss (uid, last_day);
