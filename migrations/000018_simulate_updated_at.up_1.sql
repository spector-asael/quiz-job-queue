-- The worker updates the job queue after doing some work
-- This type of update we should learn to the DB to do (trigger)
UPDATE jobs
SET
 progress = 50,
 result  = result || '{"blurred_path":    "uploads/processed/blur_c9d0e1f2.jpg"}'::jsonb,
updated_at = now()
WHERE payload->>'original_filename' = 'cockscomb_basin.jpg';
