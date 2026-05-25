-- Integration test: delete_with_where
DELETE FROM users WHERE id = '1';
SELECT * FROM users;
