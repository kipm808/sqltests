-- Integration test: exists_with_values_table
SELECT CASE WHEN EXISTS(SELECT * FROM (VALUES (1), (2)) t(x)) THEN 1 ELSE 0 END AS r;
