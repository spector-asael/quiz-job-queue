-- updated_at is updated by a trigger
UPDATE jobs
SET progress = 60
WHERE payload->>'original_filename' = 'cockscomb_basin.jpg';
