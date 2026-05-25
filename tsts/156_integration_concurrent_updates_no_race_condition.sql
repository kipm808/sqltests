-- Integration test: concurrent_updates_no_race_condition
SELECT * FROM balance WHERE id = '1';
UPDATE balance SET amount = '{}' WHERE id = '1';
