-- Integration test: and_with_null_false
SELECT CASE WHEN (FALSE AND NULL) IS FALSE THEN 1 ELSE 0 END AS r;
