-- Select all columns from users
use ecommerce_db;
SELECT * 
FROM users;

-- Select specific columns from products
SELECT name, price, stock 
FROM products;

-- Get users with a Gmail email address
SELECT user_id, name, email 
FROM users
WHERE email LIKE '%@gmail.com';

-- Find products cheaper than 500
SELECT product_id, name, price 
FROM products
WHERE price < 500;

-- Find products between 1000 and 5000
SELECT product_id, name, price 
FROM products
WHERE price BETWEEN 1000 AND 5000;

-- Get orders placed by a specific user (e.g., user_id = 2)
SELECT order_id, user_id, order_date, status 
FROM orders
WHERE user_id = 2;

-- Get all orders that are not yet delivered
SELECT order_id, user_id, status 
FROM orders
WHERE status != 'Delivered';

SELECT product_id, name, price, stock
FROM products
WHERE price < 500 AND stock > 20;


-- OR: Get products that are either out of stock OR cost more than 10,000

SELECT product_id, name, price, stock
FROM products
WHERE stock = 0 OR price > 10000;


-- LIKE: Get users whose name starts with 'A'

SELECT user_id, name, email
FROM users
WHERE name LIKE 'A%';


-- LIKE with wildcards: Find users with '123' anywhere in phone number

SELECT user_id, name, phone
FROM users
WHERE phone LIKE '%123%';


-- BETWEEN: Get products priced between 2000 and 5000

SELECT product_id, name, price
FROM products
WHERE price BETWEEN 2000 AND 5000;


-- BETWEEN with dates: Get orders placed between Sept 1 and Sept 15, 2025

SELECT order_id, user_id, order_date, status
FROM orders
WHERE order_date BETWEEN '2025-09-01' AND '2025-09-15';
 
-- Get top 5 most expensive products
SELECT product_id, name, price 
FROM products
ORDER BY price DESC
LIMIT 5;

-- List products with low stock (less than 10)
SELECT product_id, name, stock 
FROM products
WHERE stock < 10
ORDER BY stock ASC;

-- Show payments greater than 2000, ordered by newest first
SELECT payment_id, order_id, amount, payment_date 
FROM payments
WHERE amount > 2000
ORDER BY payment_date DESC;

-- Join: Get order items with product name and price
SELECT oi.order_item_id, p.name AS product_name, oi.quantity, oi.price 
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id;

-- Join: Get all orders with user name and status
SELECT o.order_id, u.name AS customer_name, o.status, o.order_date 
FROM orders o
JOIN users u ON o.user_id = u.user_id
ORDER BY o.order_date DESC;
