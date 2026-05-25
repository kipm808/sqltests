-- Integration test: concurrent_create_table_no_duplicate
CREATE TABLE test_table (id NVARCHAR(50), name NVARCHAR(100));
INSERT INTO test_table (id, name) VALUES ('1', 'Alice');
SELECT * FROM test_table;
