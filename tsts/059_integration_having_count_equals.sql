-- Integration test: having_count_equals
SELECT customer, COUNT(*) FROM orders GROUP BY customer HAVING COUNT(*) = 2;
