-- Full dictionary entries (vilex's export, docs/dictionary-plan.md), one row
-- per pair and normalized headword: `body` is the JSON list of its entries.
-- The app keeps only a lite pack for search and asks here when a word is
-- opened, so the full data is never downloaded in one piece.
CREATE TABLE dictionary_entry (
  pair TEXT NOT NULL,
  norm TEXT NOT NULL,
  version INTEGER NOT NULL,
  body TEXT NOT NULL,
  PRIMARY KEY (pair, norm)
);

-- How many words each account looked up on each UTC day, so no account can
-- copy the dictionary through the API.
CREATE TABLE dictionary_usage (
  uid TEXT NOT NULL,
  day TEXT NOT NULL,
  count INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, day)
);
