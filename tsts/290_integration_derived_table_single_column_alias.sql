-- Integration test: derived_table_single_column_alias
SELECT val FROM (VALUES (42)) AS t(val);
