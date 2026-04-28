UPDATE jobs 
SET progress = 25,
result = result || '{"grayscale_path":   "uploads/processed/gray_a1b2c3d4.jpg"}'::jsonb
WHERE progress = 50;