-- Integration test: case_with_where_clause
SELECT name, CASE WHEN price > 75 THEN 'Premium' ELSE 'Standard' END AS tier FROM products WHERE active = '1';
