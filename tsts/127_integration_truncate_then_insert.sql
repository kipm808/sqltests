-- Integration test: truncate_then_insert
TRUNCATE TABLE products;
INSERT INTO products (id, name) VALUES ('1', 'NewProduct');
SELECT * FROM products;
