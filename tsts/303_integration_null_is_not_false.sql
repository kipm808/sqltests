-- Integration test: null_is_not_false
SELECT CASE WHEN (NULL IS FALSE) THEN 1 ELSE 0 END AS r;
