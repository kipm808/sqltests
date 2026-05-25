-- Integration test: having_max_greater_equal
SELECT team, MAX(score) FROM scores GROUP BY team HAVING MAX(score) >= 90;
