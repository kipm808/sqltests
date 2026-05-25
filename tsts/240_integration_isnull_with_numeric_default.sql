-- Integration test: isnull_with_numeric_default
SELECT player, ISNULL(score, 0) AS score FROM scores;
