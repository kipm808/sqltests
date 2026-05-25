-- Integration test: alter_table_does_not_affect_data
ALTER TABLE users ADD COLUMN email NVARCHAR(100);
SELECT * FROM users;
