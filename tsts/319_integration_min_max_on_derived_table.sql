-- Integration test: min_max_on_derived_table
SELECT MIN(x) AS min_val, MAX(x) AS max_val FROM (VALUES (5), (15), (10)) t(x);
