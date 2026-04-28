-- Stage 4 complete — job done
UPDATE jobs
SET
    progress = 100,
    status   = 'done',
    result   = result || '{"thumbnail_path": "uploads/processed/thumb_d3e4f5a6.jpg"}'::jsonb
WHERE payload->>'original_filename' = 'jaguar_trail.jpg';

