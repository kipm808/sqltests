-- Integration test: sum_with_null_on_derived_table
SELECT SUM(x) AS total FROM (VALUES (10), (NULL), (20)) t(x);
