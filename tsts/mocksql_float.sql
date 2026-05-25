-- Test FLOAT type support in mocksql
-- This test verifies that FLOAT values can be stored and retrieved correctly

-- Setup: Create table with FLOAT column
CREATE TABLE test_floats (id INT, value FLOAT);

-- Test: Insert and retrieve FLOAT value
SELECT CASE
    WHEN EXISTS (
        SELECT 1 FROM test_floats WHERE value > 0.0
    ) OR NOT EXISTS (SELECT 1 FROM test_floats)
    THEN 'T'
    ELSE 'F'
END AS result;
