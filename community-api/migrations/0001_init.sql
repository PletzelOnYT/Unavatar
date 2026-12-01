CREATE TABLE IF NOT EXISTS submissions (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  author_name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  object_key TEXT NOT NULL,
  actor_hash TEXT NOT NULL,
  ip_hash TEXT NOT NULL,
  status TEXT NOT NULL CHECK(status IN ('pending','approved','rejected')),
  created_at TEXT NOT NULL,
  reviewed_at TEXT
);
CREATE INDEX IF NOT EXISTS submissions_status_created ON submissions(status, created_at);
CREATE INDEX IF NOT EXISTS submissions_actor_created ON submissions(actor_hash, created_at);
CREATE INDEX IF NOT EXISTS submissions_ip_created ON submissions(ip_hash, created_at);

CREATE TABLE IF NOT EXISTS morphs (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  author_name TEXT NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  object_key TEXT NOT NULL,
  created_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS morphs_created ON morphs(created_at DESC);
