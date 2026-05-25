-- Integration test: having_min_less_than
SELECT category, MIN(price) FROM products GROUP BY category HAVING MIN(price) < 15;
