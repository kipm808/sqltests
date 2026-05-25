-- Integration test: parameterized_query_update
SELECT * FROM users;
UPDATE users SET name = 'Charlie' WHERE id = @UserId;
