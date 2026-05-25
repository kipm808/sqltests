-- Integration test: subquery_in_where_all_match
SELECT * FROM products WHERE category_id IN (SELECT id FROM categories);
