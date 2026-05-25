-- Integration test: left_join_with_column_projection
SELECT item, name FROM orders LEFT JOIN customers ON orders.customer_id = customers.id;
