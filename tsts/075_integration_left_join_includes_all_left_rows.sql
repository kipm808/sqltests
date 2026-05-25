-- Integration test: left_join_includes_all_left_rows
SELECT * FROM orders LEFT JOIN customers ON orders.customer_id = customers.id;
