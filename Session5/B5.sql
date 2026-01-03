CREATE DATABASE IF NOT EXISTS b5;
USE b5;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATETIME,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 1000000, '2024-01-01 08:00:00', 'completed'),
(2, 2000000, '2024-01-01 09:00:00', 'completed'),
(3, 1500000, '2024-01-01 10:00:00', 'pending'),
(4, 500000, '2024-01-01 11:00:00', 'cancelled'),
(5, 3000000, '2024-01-01 12:00:00', 'completed'),
(6, 4000000, '2024-01-01 13:00:00', 'pending'),
(7, 2500000, '2024-01-01 14:00:00', 'completed'),
(8, 1200000, '2024-01-01 15:00:00', 'completed'),
(9, 800000, '2024-01-01 16:00:00', 'pending'),
(10, 5000000, '2024-01-01 17:00:00', 'completed'),
(11, 1100000, '2024-01-01 18:00:00', 'completed'),
(12, 2200000, '2024-01-01 19:00:00', 'pending'),
(13, 3300000, '2024-01-01 20:00:00', 'completed'),
(14, 4400000, '2024-01-01 21:00:00', 'completed'),
(15, 5500000, '2024-01-01 22:00:00', 'pending'),
(16, 6600000, '2024-01-01 23:00:00', 'completed'),
(17, 7700000, '2024-01-02 00:00:00', 'completed'),
(18, 8800000, '2024-01-02 01:00:00', 'pending');

SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 0;

SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 5;

SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 10;