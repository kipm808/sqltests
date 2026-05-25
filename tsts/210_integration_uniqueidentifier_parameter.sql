-- Integration test: uniqueidentifier_parameter
SELECT * FROM users WHERE id = @UserId;
