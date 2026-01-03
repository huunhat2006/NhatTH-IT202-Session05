CREATE DATABASE IF NOT EXISTS b4;
USE b4;

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT,
    status ENUM('active', 'inactive')
);

INSERT INTO products (product_name, price, stock, sold_quantity, status) VALUES
('SP 1', 1500000, 100, 500, 'active'), 
('SP 2', 2500000, 80, 450, 'active'),
('SP 3', 1200000, 150, 400, 'active'), 
('SP 4', 3500000, 40, 350, 'active'),
('SP 5', 500000, 200, 300, 'active'),  
('SP 6', 4500000, 30, 280, 'active'),
('SP 7', 1800000, 90, 250, 'active'),  
('SP 8', 900000, 120, 220, 'active'),
('SP 9', 6000000, 20, 200, 'active'),  
('SP 10', 1100000, 110, 180, 'active'),
('SP 11', 1300000, 100, 150, 'active'), 
('SP 12', 2100000, 70, 120, 'active'),
('SP 13', 850000, 160, 100, 'active'),  
('SP 14', 4000000, 25, 80, 'active'),
('SP 15', 1700000, 95, 60, 'active'),   
('SP 16', 5000000, 15, 50, 'active');

SELECT * FROM products 
ORDER BY sold_quantity DESC 
LIMIT 10;

SELECT * FROM products 
ORDER BY sold_quantity DESC 
LIMIT 5 OFFSET 10;

SELECT * FROM products 
WHERE price < 2000000 
ORDER BY sold_quantity DESC;