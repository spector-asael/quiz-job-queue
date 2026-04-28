 -- Simulate Go adding an entry to the DB
        INSERT INTO jobs (payload) VALUES
   (
    '{
        "original_filename": "jaguar_trail.jpg",
        "stored_path":       "uploads/d3e4f5a6.jpg",
        "mime_type":         "image/jpeg",
        "file_size":         3145728
    }'::jsonb
  );
