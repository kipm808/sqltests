-- Integration test: parameterized_query_multiple_params
SELECT * FROM users WHERE id = @UserId AND age = @Age;
