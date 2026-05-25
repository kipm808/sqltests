-- Integration test: subquery_not_in
SELECT * FROM items WHERE id NOT IN (SELECT id FROM blocked);
