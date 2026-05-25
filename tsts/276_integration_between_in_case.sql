-- Integration test: between_in_case
SELECT CASE WHEN 5 BETWEEN 1 AND 10 THEN 'Y' ELSE 'N' END AS r;
