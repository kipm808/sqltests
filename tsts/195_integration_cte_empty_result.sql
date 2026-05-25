-- Integration test: cte_empty_result
WITH ActiveItems AS (SELECT * FROM items WHERE status = 'active') SELECT id FROM ActiveItems;
