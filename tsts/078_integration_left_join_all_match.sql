-- Integration test: left_join_all_match
SELECT * FROM orders LEFT JOIN customers ON orders.customer_id = customers.id;
