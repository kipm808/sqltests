-- Integration test: and_with_null_true
SELECT CASE WHEN (TRUE AND NULL) IS NULL THEN 1 ELSE 0 END AS r;
