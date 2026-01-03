CREATE DATABASE b1;
USE b1;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    status ENUM('active', 'inactive')
);

INSERT INTO products (product_name, price, stock, status) VALUES
('iPhone 15 Pro', 28000000, 50, 'active'),
('Samsung S24 Ultra', 25000000, 30, 'active'),
('Tai nghe cũ', 500000, 10, 'inactive'),
('Ốp lưng Silicon', 150000, 100, 'active'),
('MacBook M3', 35000000, 15, 'active'),
('Chuột máy tính lỗi', 200000, 5, 'inactive');

SELECT * FROM products;

SELECT * FROM products 
WHERE status = 'active';

SELECT * FROM products 
WHERE price > 1000000;

SELECT * FROM products 
WHERE status = 'active' 
ORDER BY price ASC;