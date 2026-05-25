-- Integration test: or_with_null_true
SELECT CASE WHEN (TRUE OR NULL) IS TRUE THEN 1 ELSE 0 END AS r;
