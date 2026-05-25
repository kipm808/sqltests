-- Integration test: in_list_case
SELECT CASE WHEN 5 IN (2, 5, 8) THEN 'Y' ELSE 'N' END AS r;
