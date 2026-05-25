-- Integration test: update_missing_table_is_noop
UPDATE ghost SET id = '2' WHERE id = '1';
