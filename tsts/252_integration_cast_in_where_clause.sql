-- Integration test: cast_in_where_clause
SELECT name FROM items WHERE CAST(id AS INT) > 8;
