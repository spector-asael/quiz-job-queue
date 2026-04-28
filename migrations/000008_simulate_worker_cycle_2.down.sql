UPDATE jobs 
SET progress = 0
WHERE status = 'processing'
  AND progress = 25;