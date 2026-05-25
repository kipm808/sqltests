-- Integration test: exists_with_additional_where_clause
SELECT name FROM customers WHERE EXISTS (SELECT 1 FROM orders WHERE customerid = customers.id AND amount > 75);
