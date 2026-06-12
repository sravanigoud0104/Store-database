-- queries.sql

USE dmart;

-- Get all customers
SELECT * FROM customers;

-- Get all products
SELECT * FROM products;

-- Get all orders
SELECT * FROM orders;

-- Find all products under Groceries category
SELECT name, price, stock
FROM products
WHERE category = 'Groceries';

-- Find products that cost less than 100
SELECT name, category, price
FROM products
WHERE price < 100;

-- Find customers from Mumbai
SELECT full_name, email, phone
FROM customers
WHERE city = 'Mumbai';

-- Get all orders placed in 2025
SELECT order_id, customer_id, product_id, order_date, total_amount
FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-12-31';

-- Get each order with customer name and product name
SELECT
    o.order_id,
    c.full_name   AS customer,
    p.name        AS product,
    o.quantity,
    o.total_amount,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON o.product_id  = p.product_id;

-- Total amount spent by each customer
SELECT
    c.full_name,
    COUNT(o.order_id)   AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

-- Best selling products by quantity
SELECT
    p.name,
    p.category,
    SUM(o.quantity) AS total_sold
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.name, p.category
ORDER BY total_sold DESC;

-- Products that are running low on stock (below 100 units)
SELECT name, category, stock
FROM products
WHERE stock < 100
ORDER BY stock ASC;

-- Update stock after an order is placed
UPDATE products
SET stock = stock - 1
WHERE product_id = 1;

-- Delete a customer record
-- DELETE FROM customers WHERE customer_id = 5;
