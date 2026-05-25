-- Integration test: logical_or_operator
SELECT CASE WHEN 1 = 2 OR 3 = 3 THEN 'T' ELSE 'F' END AS result;
