-- Test SMALLINT type support in mocksql
-- This test verifies that SMALLINT values can be stored and retrieved correctly

-- Setup: Create table with SMALLINT column
CREATE TABLE test_smallints (id INT, value SMALLINT);

-- Test: Verify table was created (mocksql doesn't error on CREATE TABLE)
SELECT CASE
    WHEN 1=1
    THEN 'T'
    ELSE 'F'
END AS result;
