-- Integration test: not_exists_uncorrelated_empty_table
SELECT name FROM customers WHERE NOT EXISTS (SELECT 1 FROM orders);
