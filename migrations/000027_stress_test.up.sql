-- Test how our system performs under load
INSERT INTO jobs (status, progress, payload, result, error_msg)
SELECT
    status,
    CASE status
        WHEN 'pending'    THEN 0
        WHEN 'processing' THEN (random() * 99)::INTEGER
        WHEN 'done'       THEN 100
        WHEN 'failed'     THEN (random() * 99)::INTEGER
    END,
-- Test how our system performs under load
jsonb_build_object(
        'original_filename', 'file_' || i || '.jpg',
        'stored_path',       'uploads/' || md5(i::text) || '.jpg',
        'mime_type',         CASE WHEN random() > 0.2
                                  THEN 'image/jpeg'
                                  ELSE 'image/png'
                             END,
        'file_size', (random() * 10000000)::INTEGER
    ),
-- Test how our system performs under load
CASE status
        WHEN 'done' THEN jsonb_build_object(
            'grayscale_path',  'uploads/processed/gray_'   || md5(i::text) || '.jpg',
            'blurred_path',    'uploads/processed/blur_'   || md5(i::text) || '.jpg',
            'scaled_path',     'uploads/processed/scaled_' || md5(i::text) || '.jpg',
            'thumbnail_path',  'uploads/processed/thumb_'  || md5(i::text) || '.jpg'
        )
        ELSE '{}'::jsonb
    END,
-- Test how our system performs under load
CASE status
        WHEN 'failed' THEN 'ImageProcessingError: stage ' || (random()*4)::INTEGER
        ELSE NULL
    END
FROM generate_series(1, 50000) AS i,
LATERAL (
    SELECT (ARRAY['pending','processing','done','failed'])[
        -- Force exactly 25% per status using modulo — no randomness
        (((i - 1) % 4) + 1)
    ] AS status
) AS s;

