-- Integration test: offset_fetch_pagination
SELECT * FROM users ORDER BY id OFFSET 2 ROWS FETCH NEXT 2 ROWS ONLY;
