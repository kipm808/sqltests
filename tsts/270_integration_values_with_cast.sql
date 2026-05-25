-- Integration test: values_with_cast
SELECT * FROM (VALUES (CAST(4.8 AS INTEGER)), (CAST(3.2 AS INTEGER))) AS t;
