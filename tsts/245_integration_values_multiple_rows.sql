-- Integration test: values_multiple_rows
SELECT * FROM (VALUES (1, 'A'), (2, 'B'), (3, 'C')) AS t;
