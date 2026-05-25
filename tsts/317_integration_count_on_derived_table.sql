-- Integration test: count_on_derived_table
SELECT COUNT(*) AS cnt FROM (VALUES (1), (2), (3)) t(x);
