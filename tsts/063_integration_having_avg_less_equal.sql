-- Integration test: having_avg_less_equal
SELECT city, AVG(temp) FROM temps GROUP BY city HAVING AVG(temp) <= 60;
