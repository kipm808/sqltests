-- Integration test: is_false_predicate
SELECT CASE WHEN (FALSE IS FALSE) THEN 1 ELSE 0 END AS r;
