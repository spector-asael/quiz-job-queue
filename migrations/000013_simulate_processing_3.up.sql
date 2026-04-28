UPDATE jobs
SET
    progress = 50,
    result   = result || '{"blurred_path": "uploads/processed/blur_a1b2c3d4.jpg"}'::jsonb
WHERE status = 'processing';
