-- Integration test: cte_with_order_by
WITH AffordableItems AS (SELECT name FROM products WHERE price < '30') SELECT name FROM AffordableItems ORDER BY name;
