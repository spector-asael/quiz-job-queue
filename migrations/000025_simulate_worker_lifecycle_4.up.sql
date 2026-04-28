-- Stage 3 complete
UPDATE jobs
SET
    progress = 75,
    result   = result || '{"scaled_path": "uploads/processed/scaled_d3e4f5a6.jpg"}'::jsonb
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';
