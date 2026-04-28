UPDATE jobs 
SET status = 'pending', 
    progress = 0
WHERE status = 'processing' 
  AND payload->>'original_filename' = 'jaguar_trail.jpg';