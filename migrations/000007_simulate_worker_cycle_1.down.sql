UPDATE jobs
SET status = 'pending',
    progress = 0
WHERE status = 'processing'
  AND progress = 0;