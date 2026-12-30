ALTER TABLE decks ADD COLUMN generation_job_id TEXT;
CREATE UNIQUE INDEX decks_generation_job_id ON decks(generation_job_id);

ALTER TABLE cards ADD COLUMN generation_job_id TEXT;
CREATE UNIQUE INDEX cards_generation_job_question ON cards(generation_job_id, q);

CREATE TABLE question_jobs (
  id TEXT PRIMARY KEY,
  kind TEXT NOT NULL CHECK (kind IN ('create', 'more')),
  status TEXT NOT NULL CHECK (status IN ('queued', 'running', 'complete', 'failed')),
  phase TEXT NOT NULL,
  progress INTEGER NOT NULL DEFAULT 0,
  total INTEGER NOT NULL DEFAULT 0,
  made INTEGER NOT NULL DEFAULT 0,
  failed INTEGER NOT NULL DEFAULT 0,
  deck_id INTEGER,
  error TEXT,
  created INTEGER NOT NULL,
  updated INTEGER NOT NULL
);

CREATE INDEX question_jobs_updated ON question_jobs(updated);
