-- Integration test: or_with_null_false
SELECT CASE WHEN (FALSE OR NULL) IS NULL THEN 1 ELSE 0 END AS r;
