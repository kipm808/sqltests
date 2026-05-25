-- Integration test: decimal_parameter_negative
SELECT * FROM transactions WHERE amount = @Amount;
