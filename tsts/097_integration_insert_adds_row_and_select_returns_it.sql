-- Integration test: insert_adds_row_and_select_returns_it
INSERT INTO users (id, name) VALUES ('2', 'Bob');
SELECT * FROM users;
