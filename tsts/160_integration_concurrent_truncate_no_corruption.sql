-- Integration test: concurrent_truncate_no_corruption
TRUNCATE TABLE logs;
INSERT INTO logs (id) VALUES ('{}');
