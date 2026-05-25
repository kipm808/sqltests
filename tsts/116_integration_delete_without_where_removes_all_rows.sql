-- Integration test: delete_without_where_removes_all_rows
DELETE FROM users;
SELECT * FROM users;
