-- Integration test: inner_join_no_match_returns_empty
SELECT * FROM orders INNER JOIN users ON orders.user_id = users.id;
