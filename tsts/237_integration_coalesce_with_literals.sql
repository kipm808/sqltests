-- Integration test: coalesce_with_literals
SELECT id, COALESCE(description, 'No description') AS desc FROM products;
