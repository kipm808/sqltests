-- Integration test: min_max_with_group_by
SELECT team, MIN(score), MAX(score) FROM scores GROUP BY team;
