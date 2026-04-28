UPDATE jobs 
SET status = 'processing', progress = 25
WHERE status = 'done' AND progress = 100;