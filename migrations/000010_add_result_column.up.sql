-- result starts off as an empty object. For each completed
-- operation we add an entry into the object
-- always remember to initialize result to '{}' to make the
-- appending of new entries possible
  ALTER TABLE jobs
  ADD COLUMN result JSONB NOT NULL DEFAULT '{}',
  ADD COLUMN error_msg TEXT;
