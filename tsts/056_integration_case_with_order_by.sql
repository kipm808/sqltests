-- Integration test: case_with_order_by
SELECT name, CASE WHEN qty > 10 THEN 'High' ELSE 'Low' END AS stock FROM items ORDER BY name ASC;
