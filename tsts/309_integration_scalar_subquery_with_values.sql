-- Integration test: scalar_subquery_with_values
SELECT CASE WHEN (SELECT a FROM (VALUES (100)) t(a)) = 100 THEN 1 ELSE 0 END AS r;
