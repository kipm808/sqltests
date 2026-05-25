-- Integration test: cte_select_star
WITH Filtered AS (SELECT * FROM data WHERE col1 = 'a') SELECT * FROM Filtered;
