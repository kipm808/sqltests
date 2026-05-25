-- Integration test: case_expression_false
SELECT CASE WHEN 1 = 2 THEN 'T' ELSE 'F' END AS result;
