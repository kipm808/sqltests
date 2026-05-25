-- Integration test: complex_case_expression
SELECT CASE WHEN CAST(4.8 AS INTEGER) = 5 AND CAST(4.2 AS INTEGER) = 4 THEN 'T' ELSE 'F' END AS result;
