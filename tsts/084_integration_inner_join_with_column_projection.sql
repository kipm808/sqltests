-- Integration test: inner_join_with_column_projection
SELECT name, item FROM orders INNER JOIN users ON orders.user_id = users.id;
