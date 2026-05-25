-- Integration test: concurrent_inserts_no_lost_updates
SELECT COUNT(*) FROM counters;
INSERT INTO counters (id, value) VALUES ('{}', '{}');
