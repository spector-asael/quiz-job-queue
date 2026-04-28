UPDATE jobs 
SET progress = 75 
WHERE payload->>'original_filename' = 'cockscomb_basin.jpg';