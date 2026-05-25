-- Integration test: case_insensitive_column_reference
SELECT CASE WHEN T.HeLlO=t.hello THEN 1 ELSE 0 END AS result FROM (VALUES (42)) AS t(hello);
