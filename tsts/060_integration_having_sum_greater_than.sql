-- Integration test: having_sum_greater_than
SELECT region, SUM(amount) FROM sales GROUP BY region HAVING SUM(amount) > 200;
