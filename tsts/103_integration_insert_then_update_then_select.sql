-- Integration test: insert_then_update_then_select
INSERT INTO products (id, name) VALUES ('1', 'Widget');
UPDATE products SET name = 'Gadget' WHERE id = '1';
SELECT * FROM products;
