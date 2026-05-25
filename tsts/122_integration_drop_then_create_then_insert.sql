-- Integration test: drop_then_create_then_insert
DROP TABLE products;
CREATE TABLE products (id NVARCHAR(50), name NVARCHAR(100));
INSERT INTO products (id, name) VALUES ('1', 'NewProduct');
SELECT * FROM products;
