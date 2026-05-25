-- Integration test: truncate_table_removes_all_rows
TRUNCATE TABLE users;
SELECT * FROM users;
