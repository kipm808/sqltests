-- Integration test: derived_table_alias_with_expressions
SELECT a, b FROM (VALUES (1+1, 2*3)) AS t(a, b);
