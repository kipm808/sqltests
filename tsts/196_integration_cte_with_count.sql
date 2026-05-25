-- Integration test: cte_with_count
WITH Clicks AS (SELECT * FROM events WHERE type = 'click') SELECT user FROM Clicks;
