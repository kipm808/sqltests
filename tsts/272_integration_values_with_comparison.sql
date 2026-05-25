-- Integration test: values_with_comparison
SELECT * FROM (VALUES (5 > 3), (2 < 1)) AS t;
