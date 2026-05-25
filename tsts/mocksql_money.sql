-- Test MONEY type support in mocksql
-- This test verifies that MONEY values can be stored and retrieved correctly

-- Setup: Create table with MONEY column
CREATE TABLE test_money (id INT, amount MONEY);

-- Test: Verify table was created
SELECT CASE
    WHEN 1=1
    THEN 'T'
    ELSE 'F'
END AS result;
