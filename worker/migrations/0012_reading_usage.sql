-- How many reading summaries each account had checked by AI on each UTC day
-- (docs/learning-methods-plan.md, step 5, SQ3R). Summaries are not stored.
CREATE TABLE reading_usage (
  uid TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, day)
);
