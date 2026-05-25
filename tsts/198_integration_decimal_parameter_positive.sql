-- Integration test: decimal_parameter_positive
SELECT * FROM products WHERE price = @Price;
