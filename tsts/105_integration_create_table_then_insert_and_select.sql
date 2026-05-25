-- Integration test: create_table_then_insert_and_select
CREATE TABLE things (id NVARCHAR(50), name NVARCHAR(100));
INSERT INTO things (id, name) VALUES ('1', 'Hammer');
SELECT * FROM things;
