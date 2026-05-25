-- Integration test: concurrent_drop_and_create_no_corruption
DROP TABLE IF EXISTS temp_table;
CREATE TABLE temp_table (id NVARCHAR(50), name NVARCHAR(100));
