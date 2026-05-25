-- Integration test: null_between_high_bound
SELECT CASE WHEN (5 BETWEEN 1 AND NULL) IS NULL THEN 1 ELSE 0 END AS r;
