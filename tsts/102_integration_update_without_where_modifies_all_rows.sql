-- Integration test: update_without_where_modifies_all_rows
UPDATE users SET name = 'Everyone';
SELECT * FROM users;
