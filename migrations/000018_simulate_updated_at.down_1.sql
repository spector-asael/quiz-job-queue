UPDATE jobs 
SET progress = 100, 
    status = 'done',
    result = result || '{"thumbnail_path": "uploads/processed/thumb_a1b2c3d4.jpg"}'::jsonb
WHERE progress = 50;
