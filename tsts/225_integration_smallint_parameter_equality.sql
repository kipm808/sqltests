-- Integration test: smallint_parameter_equality
SELECT * FROM inventory WHERE quantity = @Qty;
