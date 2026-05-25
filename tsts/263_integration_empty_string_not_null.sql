-- Integration test: empty_string_not_null
SELECT CASE WHEN '' IS NOT NULL THEN 'T' ELSE 'F' END AS result;
