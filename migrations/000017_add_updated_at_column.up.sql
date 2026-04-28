-- add a column for updates
ALTER TABLE jobs
ADD COLUMN updated_at TIMESTAMPTZ NOT NULL DEFAULT now();

UPDATE jobs SET updated_at = created_at;
