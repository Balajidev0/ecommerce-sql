-- =====================================================
-- Create Database
-- =====================================================
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- =====================================================
-- Create Tables
-- =====================================================
-- Customers Table
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255)
);

-- Orders Table
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Products Table
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT
);

-- =====================================================
-- Insert Sample Data
-- =====================================================
INSERT INTO customers (name, email, address) VALUES
('Alice', 'alice@example.com', '123 Main St'),
('Bob', 'bob@example.com', '456 Oak St'),
('Charlie', 'charlie@example.com', '789 Pine St');

INSERT INTO products (name, price, description) VALUES
('Product A', 50.00, 'High-quality product A'),
('Product B', 75.00, 'Durable product B'),
('Product C', 60.00, 'Affordable product C'),
('Product D', 120.00, 'Premium product D');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 200.00),
(2, CURDATE() - INTERVAL 10 DAY, 100.00),
(3, CURDATE() - INTERVAL 40 DAY, 250.00);

-- =====================================================
-- Queries
-- =====================================================

-- 1. Retrieve all customers who have placed an order in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- 2. Get the total amount of all orders placed by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

-- 3. Update the price of Product C to 45.00
UPDATE products
SET price = 45.00
WHERE name = 'Product C';

-- 4. Add a new column discount to the products table
ALTER TABLE products ADD COLUMN discount DECIMAL(5,2) DEFAULT 0.00;

-- 5. Retrieve the top 3 products with the highest price
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- 6. Get the names of customers who have ordered Product A
-- (Normalize with order_items to track products per order)

-- Creating order_items table
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2), -- Alice bought 2 of Product A
(1, 2, 1),
(2, 3, 1), -- Bob bought 1 of Product C
(3, 4, 1); -- Charlie bought 1 of Product D

-- Now the query:
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- 7. Join the orders and customers tables to retrieve the customer's name and order date for each order
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- 8. Retrieve the orders with a total amount greater than 150.00
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- 9. Normalize the database by using order_items table (already created above)
-- Orders table is already updated to reference order_items via FK.

-- 10. Retrieve the average total of all orders
SELECT AVG(total_amount) AS avg_order_value
FROM orders;
