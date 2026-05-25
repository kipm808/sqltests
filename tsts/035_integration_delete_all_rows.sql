-- Integration test: delete_all_rows
DELETE FROM users WHERE id = '1';
DELETE FROM users WHERE id = '2';
SELECT * FROM users;
