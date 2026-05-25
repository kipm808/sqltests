-- Integration test: money_parameter_large_value
SELECT * FROM contracts WHERE value > @MinValue;
