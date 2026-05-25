-- Integration test: date_func_with_where_clause
SELECT id, DATEADD(day, 7, orderdate) AS delivery FROM orders WHERE id = '1';
