CREATE DATABASE IF NOT EXISTS b3;
USE b3;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 2000000, '2024-01-01', 'completed'),
(2, 6000000, '2024-01-02', 'completed'),
(3, 1500000, '2024-01-03', 'pending'),
(4, 8000000, '2024-01-04', 'completed'),
(5, 4500000, '2024-01-05', 'cancelled'),
(6, 12000000, '2024-01-06', 'completed'),
(7, 3000000, '2024-01-07', 'completed'),
(8, 7000000, '2024-01-08', 'pending');

SELECT * FROM orders 
WHERE status = 'completed';

SELECT * FROM orders 
WHERE total_amount > 5000000;

SELECT * FROM orders 
ORDER BY order_date DESC 
LIMIT 5;

SELECT * FROM orders 
WHERE status = 'completed' 
ORDER BY total_amount DESC;