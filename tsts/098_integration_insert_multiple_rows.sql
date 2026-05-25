-- Integration test: insert_multiple_rows
INSERT INTO items (id, name) VALUES ('1', 'Hammer');
INSERT INTO items (id, name) VALUES ('2', 'Wrench');
INSERT INTO items (id, name) VALUES ('3', 'Drill');
SELECT * FROM items;
