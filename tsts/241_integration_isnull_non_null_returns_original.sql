-- Integration test: isnull_non_null_returns_original
SELECT id, ISNULL(value, 'default') AS value FROM data;
