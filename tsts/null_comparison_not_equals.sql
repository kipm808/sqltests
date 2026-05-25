-- NULL comparison with not equals
SELECT CASE WHEN NULL <> NULL THEN 'T' ELSE 'F' END AS null_ne_null;
SELECT CASE WHEN (NULL <> NULL) IS NULL THEN 'T' ELSE 'F' END AS result_is_null;
SELECT CASE WHEN 5 <> NULL THEN 'T' ELSE 'F' END AS five_ne_null;
SELECT CASE WHEN (5 <> NULL) IS NULL THEN 'T' ELSE 'F' END AS result_is_null;
