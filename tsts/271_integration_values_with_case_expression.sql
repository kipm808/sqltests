-- Integration test: values_with_case_expression
SELECT * FROM (VALUES (CASE WHEN 1 = 1 THEN 'yes' ELSE 'no' END)) AS t;
