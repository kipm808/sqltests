-- ISNULL vs COALESCE comparison
SELECT ISNULL(NULL, 'default') AS isnull_result;
SELECT COALESCE(NULL, 'default') AS coalesce_result;
SELECT ISNULL('value', 'default') AS isnull_with_value;
SELECT COALESCE('value', 'default') AS coalesce_with_value;
