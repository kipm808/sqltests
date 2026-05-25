-- Integration test: money_parameter_negative
SELECT * FROM ledger WHERE amount = @Amount;
