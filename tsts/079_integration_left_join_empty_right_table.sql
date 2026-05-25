-- Integration test: left_join_empty_right_table
SELECT * FROM items LEFT JOIN tags ON items.id = tags.item_id;
