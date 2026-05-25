-- Integration test: union_with_where_clause
SELECT id FROM orders1 WHERE status = 'active' UNION SELECT id FROM orders2 WHERE status = 'active';
