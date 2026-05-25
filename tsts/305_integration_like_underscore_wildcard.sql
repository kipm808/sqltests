-- Integration test: like_underscore_wildcard
SELECT CASE WHEN 'HELLO' LIKE 'H_LLO' THEN 1 ELSE 0 END AS r;
