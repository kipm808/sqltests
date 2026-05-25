-- Integration test: update_returns_correct_row_count
UPDATE users SET dept = 'Engineering' WHERE dept = 'IT';
UPDATE users SET dept = 'Finance' WHERE id = '3';
UPDATE users SET dept = 'Sales' WHERE id = '999';
