-- Integration test: not_exists_all_have_matches
SELECT name FROM customers WHERE NOT EXISTS (SELECT 1 FROM orders WHERE customerid = customers.id);
