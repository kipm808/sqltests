-- Integration test: cast_null_handling
SELECT CASE WHEN CAST(NULL AS INTEGER) IS NULL THEN 'T' ELSE 'F' END AS result;
