-- Integration test: derived_table_without_column_aliases
SELECT * FROM (VALUES (1, 2)) AS t;
