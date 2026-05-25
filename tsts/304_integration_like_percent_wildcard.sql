-- Integration test: like_percent_wildcard
SELECT CASE WHEN 'HELLO' LIKE 'HEL%' THEN 1 ELSE 0 END AS r;
