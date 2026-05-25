-- Integration test: numeric_parameter_with_scale
SELECT * FROM measurements WHERE value = @Value;
