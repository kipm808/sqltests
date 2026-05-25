-- Integration test: left_join_with_where_clause
SELECT * FROM orders LEFT JOIN customers ON orders.customer_id = customers.id WHERE status = 'pending';
