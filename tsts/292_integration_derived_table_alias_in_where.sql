-- Integration test: derived_table_alias_in_where
SELECT num FROM (VALUES (6), (10), (15)) AS t(num) WHERE num > 7;
