-- Integration test: null_between_propagation
SELECT CASE WHEN (NULL BETWEEN 1 AND 10) IS NULL THEN 1 ELSE 0 END AS r;
