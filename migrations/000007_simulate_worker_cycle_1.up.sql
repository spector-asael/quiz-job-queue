 -- the worker claims the oldest job 
  UPDATE jobs
  SET status = 'processing', progress = 0
  WHERE  id = (
    SELECT id FROM jobs
    WHERE  status = 'pending'
    ORDER  BY created_at
    LIMIT  1
  );
