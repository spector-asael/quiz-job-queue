DELETE FROM jobs
WHERE payload @> '{"stored_path": "uploads/a1b2c3d4.jpg"}'::jsonb
   OR payload @> '{"stored_path": "uploads/e5f6a7b8.png"}'::jsonb
   OR payload @> '{"stored_path": "uploads/c9d0e1f2.jpg"}'::jsonb;