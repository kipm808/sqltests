-- Integration test: cte_with_additional_filter
WITH ActiveUsers AS (SELECT * FROM users WHERE active = '1') SELECT name FROM ActiveUsers WHERE age > '18';
