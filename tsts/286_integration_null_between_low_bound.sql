-- Integration test: null_between_low_bound
SELECT CASE WHEN (5 BETWEEN NULL AND 10) IS NULL THEN 1 ELSE 0 END AS r;
