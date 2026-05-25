-- Integration test: rollback_does_not_undo_changes
BEGIN TRANSACTION;
INSERT INTO items (id, name) VALUES ('1', 'Widget');
ROLLBACK;
SELECT * FROM items;
