-- Integration test: union_with_order_by
SELECT name FROM group1 UNION SELECT name FROM group2 ORDER BY name ASC;
