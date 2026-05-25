-- Integration test: float_parameter_in_query
SELECT * FROM products WHERE price > @MinPrice;
