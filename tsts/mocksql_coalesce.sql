-- Test COALESCE function support in mocksql
-- COALESCE returns the first non-NULL value from a list of arguments

SELECT CASE
    WHEN COALESCE(NULL, NULL, 'default') = 'default'
    THEN 'T'
    ELSE 'F'
END AS result;
