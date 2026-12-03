-- How many 4-3-2 talks each account had AI feedback on each UTC day
-- (docs/learning-methods-plan.md, step 3). Only the transcripts reach the
-- Worker, never audio, and they are not stored.
CREATE TABLE speaking_usage (
  uid TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, day)
);
