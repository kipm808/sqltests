-- Integration test: like_case_sensitive
SELECT CASE WHEN 'HELLO' NOT LIKE 'hello' THEN 1 ELSE 0 END AS r;
