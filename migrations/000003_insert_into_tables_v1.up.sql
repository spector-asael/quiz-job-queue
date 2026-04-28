INSERT INTO jobs (payload) VALUES
(
  '{
    "original_filename": "belize_barrier_reef.jpg",
    "stored_path": "uploads/a1b2c3d4.jpg",
    "mime_type": "image/jpeg",
    "file_size": 5242880
  }'::jsonb
),
(
  '{
    "original_filename": "hummingbird.png",
    "stored_path": "uploads/e5f6a7b8.png",
    "mime_type": "image/png",
    "file_size": 2097152,
    "source": "mobile_upload"
  }'::jsonb
),
(
    '{
        "original_filename": "cockscomb_basin.jpg",
        "stored_path":       "uploads/c9d0e1f2.jpg",
        "mime_type":         "image/jpeg",
        "file_size":         8388608
    }'::jsonb
);
