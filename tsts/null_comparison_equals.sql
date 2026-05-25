-- NULL comparison with equals
SELECT CASE WHEN NULL = NULL THEN 'T' ELSE 'F' END AS null_equals_null;
SELECT CASE WHEN (NULL = NULL) IS NULL THEN 'T' ELSE 'F' END AS result_is_null;
SELECT CASE WHEN 5 = NULL THEN 'T' ELSE 'F' END AS five_equals_null;
SELECT CASE WHEN (5 = NULL) IS NULL THEN 'T' ELSE 'F' END AS result_is_null;
