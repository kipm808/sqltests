-- Integration test: cte_basic
WITH ActiveUsers AS (SELECT * FROM users WHERE active = '1') SELECT name FROM ActiveUsers;
