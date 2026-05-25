-- Integration test: coalesce_all_null_returns_null
SELECT id, COALESCE(col1, col2, col3) AS result FROM data;
