-- Integration test: scalar_subquery_in_case
SELECT CASE WHEN (SELECT x FROM nums) = 42 THEN 1 ELSE 0 END AS r;
