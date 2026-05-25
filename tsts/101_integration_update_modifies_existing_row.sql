-- Integration test: update_modifies_existing_row
UPDATE users SET name = 'Charlie' WHERE id = '2';
SELECT * FROM users;
