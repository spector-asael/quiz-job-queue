DELETE FROM jobs
WHERE payload @> '{"stored_path": "uploads/d3e4f5a6.jpg"}'::jsonb;