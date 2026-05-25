-- Integration test: exists_with_qualified_column_names
SELECT name FROM customers WHERE EXISTS (SELECT 1 FROM orders WHERE orders.customerid = customers.id);
