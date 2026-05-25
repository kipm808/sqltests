-- Integration test: sum_on_derived_table
SELECT SUM(x) AS total FROM (VALUES (10), (20), (30)) t(x);
