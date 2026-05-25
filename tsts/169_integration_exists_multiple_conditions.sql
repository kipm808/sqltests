-- Integration test: exists_multiple_conditions
SELECT name FROM customers WHERE city = 'NYC' AND EXISTS (SELECT 1 FROM orders WHERE customerid = customers.id AND status = 'shipped');
