-- Integration test: values_with_string_concat
SELECT * FROM (VALUES ('abc' || 'def'), ('hello' || 'world')) AS t;
