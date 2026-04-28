  -- job done
  UPDATE jobs
  SET status = 'done', progress = 100
  WHERE status = 'processing';
