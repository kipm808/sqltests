-- Integration test: inner_join_two_tables
SELECT * FROM orders INNER JOIN users ON orders.user_id = users.id;
