-- Integration test: uniqueidentifier_parameter_multiple
SELECT * FROM sessions WHERE session_id = @SessionId AND user_id = @UserId;
