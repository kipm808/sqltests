-- Integration test: between_not_null_returns_boolean
SELECT CASE WHEN (5 BETWEEN 1 AND 10) IS NOT NULL THEN 1 ELSE 0 END AS r;
