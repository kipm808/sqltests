-- Integration test: null_is_not_true
SELECT CASE WHEN (NULL IS TRUE) THEN 1 ELSE 0 END AS r;
