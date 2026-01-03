CREATE DATABASE IF NOT EXISTS b2;
USE b2;

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    city VARCHAR(255),
    status ENUM('active', 'inactive')
);

INSERT INTO customers (full_name, email, city, status) VALUES
('Nguyễn Văn A', 'vana@gmail.com', 'TP.HCM', 'active'),
('Trần Thị B', 'thib@gmail.com', 'Hà Nội', 'active'),
('Lê Văn C', 'vanc@gmail.com', 'TP.HCM', 'inactive'),
('Phạm Minh D', 'minhd@gmail.com', 'Hà Nội', 'active'),
('Hoàng Anh E', 'anhe@gmail.com', 'Đà Nẵng', 'active'),
('Lý Thu F', 'thuf@gmail.com', 'Hà Nội', 'inactive');

SELECT * FROM customers;

SELECT * FROM customers 
WHERE city = 'TP.HCM';

SELECT * FROM customers 
WHERE status = 'active' AND city = 'Hà Nội';

SELECT * FROM customers 
ORDER BY full_name ASC;