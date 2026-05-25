-- Integration test: exists_uncorrelated_subquery
SELECT name FROM customers WHERE EXISTS (SELECT 1 FROM orders);
