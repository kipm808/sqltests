-- Integration test: avg_on_derived_table
SELECT AVG(x) AS avg FROM (VALUES (10), (20), (30)) t(x);
