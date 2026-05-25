-- Integration test: like_escape_clause
SELECT CASE WHEN '100%' LIKE '100b%' ESCAPE 'b' THEN 1 ELSE 0 END AS r;
