-- Create two test tables
CREATE TABLE test_json (data JSON);
CREATE TABLE test_jsonb (data JSONB);
-- JSON preserves everything including ordering and duplicates
INSERT INTO test_json  VALUES ('{"b": 2, "a": 1, "b": 99}');
INSERT INTO test_jsonb VALUES ('{"b": 2, "a": 1, "b": 99}');

SELECT data FROM test_json;
SELECT data FROM test_jsonb;
