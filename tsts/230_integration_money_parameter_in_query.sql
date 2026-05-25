-- Integration test: money_parameter_in_query
SELECT * FROM items WHERE cost > @MaxCost;
