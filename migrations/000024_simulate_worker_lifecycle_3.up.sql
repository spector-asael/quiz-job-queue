-- Stage 2 complete
UPDATE jobs
SET
    progress = 50,
    result   = result || '{"blurred_path": "uploads/processed/blur_d3e4f5a6.jpg"}'::jsonb
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';
