-- update jobs
UPDATE jobs 
SET 
status = 'processing' 
WHERE status = 'pending';
