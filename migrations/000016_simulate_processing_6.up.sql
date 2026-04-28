-- Simulate a failure
UPDATE jobs
SET
    status    = 'failed',
    error_msg = 'ImageProcessingError: unsupported color profile ICC v5 in hummingbird.png'
WHERE payload->>'original_filename' = 'hummingbird.png';
