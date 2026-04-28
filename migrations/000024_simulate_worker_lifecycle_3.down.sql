UPDATE jobs
SET
    progress = 25,
    result   = result || '{"grayscale_path": "uploads/processed/gray_d3e4f5a6.jpg"}'::jsonb
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';
