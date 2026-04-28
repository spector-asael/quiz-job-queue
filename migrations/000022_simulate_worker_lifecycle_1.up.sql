-- Worker claims job
UPDATE jobs
SET status = 'processing'
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';
