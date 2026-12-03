-- How many sentences each account had translated by AI on each UTC day
-- (docs/dictionary-plan.md, "Scan"). Sentences are not stored.
CREATE TABLE translate_usage (
  uid TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, day)
);
