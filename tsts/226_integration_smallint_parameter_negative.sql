-- Integration test: smallint_parameter_negative
SELECT * FROM temperatures WHERE temp = @Temp;
