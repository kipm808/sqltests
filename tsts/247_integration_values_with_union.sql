-- Integration test: values_with_union
SELECT * FROM (VALUES (1, 'X')) AS t UNION SELECT * FROM (VALUES (2, 'Y')) AS t2;
