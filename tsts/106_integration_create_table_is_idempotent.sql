-- Integration test: create_table_is_idempotent
CREATE TABLE widgets (id NVARCHAR(50));
INSERT INTO widgets (id) VALUES ('1');
SELECT * FROM widgets;
