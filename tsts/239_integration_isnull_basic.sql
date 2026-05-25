-- Integration test: isnull_basic
SELECT id, ISNULL(notes, 'No notes') AS notes FROM orders;
