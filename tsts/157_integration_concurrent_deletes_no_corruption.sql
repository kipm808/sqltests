-- Integration test: concurrent_deletes_no_corruption
DELETE FROM items WHERE id = '{}';
SELECT * FROM items;
