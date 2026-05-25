-- Integration test: money_parameter_equality
SELECT * FROM transactions WHERE amount = @Amount;
