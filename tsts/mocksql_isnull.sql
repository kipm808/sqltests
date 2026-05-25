-- Test ISNULL function support in mocksql
-- ISNULL(value, default) returns default if value is NULL

SELECT CASE
    WHEN ISNULL(NULL, 'default') = 'default'
    THEN 'T'
    ELSE 'F'
END AS result;
