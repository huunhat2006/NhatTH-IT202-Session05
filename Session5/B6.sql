CREATE DATABASE IF NOT EXISTS b6;
USE b6;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    status ENUM('active', 'inactive')
);

INSERT INTO products (product_name, price, stock, status) VALUES
('SP A', 1200000, 50, 'active'), ('SP B', 1500000, 30, 'active'),
('SP C', 2000000, 10, 'active'), ('SP D', 2500000, 100, 'active'),
('SP E', 2800000, 15, 'active'), ('SP F', 1100000, 5, 'active'),
('SP G', 1300000, 50, 'active'), ('SP H', 1800000, 30, 'active'),
('SP I', 2200000, 10, 'active'), ('SP K', 2900000, 100, 'active'),
('SP L', 1400000, 15, 'active'), ('SP M', 2600000, 5, 'active'),
('SP N', 3500000, 50, 'active'), ('SP O', 900000, 30, 'active'),
('SP P', 1600000, 10, 'active'), ('SP Q', 2100000, 100, 'active');

SELECT * FROM products 
WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000 
ORDER BY price ASC 
LIMIT 10 OFFSET 0;

SELECT * FROM products 
WHERE status = 'active' AND price BETWEEN 1000000 AND 3000000 
ORDER BY price ASC 
LIMIT 10 OFFSET 10;