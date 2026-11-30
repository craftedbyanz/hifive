-- How many journal entries each account had reviewed by AI on each UTC day
-- (docs/journal-plan.md), so one learner can't spend the free Workers AI
-- allowance everyone shares. The entries themselves are synced records.
CREATE TABLE journal_usage (
  uid TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, day)
);
