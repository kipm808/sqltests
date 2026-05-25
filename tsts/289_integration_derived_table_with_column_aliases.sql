-- Integration test: derived_table_with_column_aliases
SELECT x, y FROM (VALUES (1, 2), (3, 4)) AS t(x, y);
