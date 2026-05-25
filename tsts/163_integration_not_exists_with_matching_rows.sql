-- Integration test: not_exists_with_matching_rows
SELECT name FROM customers WHERE NOT EXISTS (SELECT 1 FROM orders WHERE customerid = customers.id);
