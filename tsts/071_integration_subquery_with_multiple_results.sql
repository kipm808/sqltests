-- Integration test: subquery_with_multiple_results
SELECT * FROM orders WHERE product_id IN (SELECT product_id FROM featured);
