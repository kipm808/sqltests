-- Integration test: subquery_in_where_no_matches
SELECT * FROM orders WHERE customer_id IN (SELECT id FROM customers);
