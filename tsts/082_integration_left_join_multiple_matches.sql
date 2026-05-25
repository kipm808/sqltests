-- Integration test: left_join_multiple_matches
SELECT * FROM customers LEFT JOIN orders ON customers.id = orders.customer_id;
