-- || is the merge operator, not the OR operator
-- if a key already exists, the value is overwritten
-- if the key does not exist, a new one is created

UPDATE jobs
SET
    progress = 75,
    result   = result || '{"scaled_path": "uploads/processed/scaled_a1b2c3d4.jpg"}'::jsonb
WHERE status = 'processing';
