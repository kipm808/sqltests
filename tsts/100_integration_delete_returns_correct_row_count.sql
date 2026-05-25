-- Integration test: delete_returns_correct_row_count
DELETE FROM users WHERE id = '1';
DELETE FROM users WHERE id = '2' OR id = '3';
