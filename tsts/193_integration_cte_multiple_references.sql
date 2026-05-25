-- Integration test: cte_multiple_references
WITH LargeOrders AS (SELECT * FROM orders WHERE amount > '150') SELECT id FROM LargeOrders;
