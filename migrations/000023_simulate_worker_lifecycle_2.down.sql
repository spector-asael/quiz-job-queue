-- Worker claims job
UPDATE jobs
SET status = 'processing',
    progress = 0
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';
