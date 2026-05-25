-- Integration test: decimal_parameter_large_value
SELECT * FROM accounts WHERE balance = @Balance;
