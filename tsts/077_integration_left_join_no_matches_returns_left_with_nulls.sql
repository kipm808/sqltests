-- Integration test: left_join_no_matches_returns_left_with_nulls
SELECT * FROM products LEFT JOIN reviews ON products.id = reviews.product_id;
