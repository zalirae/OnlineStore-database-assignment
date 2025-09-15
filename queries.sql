
-- =================================================
-- Query a table for a single record
-- Get a single customer by ID
SELECT *
FROM Customers
WHERE customer_id = 1;


-- =================================================
-- Insert a record into a table
-- Add a new category
INSERT INTO Categories (category_name)
VALUES ('Books');

-- =================================================
-- Insert a record into a table with foreign-key data
-- Add a new product linked to 'Books' category
-- Assume Books has category_id = 4
INSERT INTO Products (product_name, price, stock, category_id)
VALUES ('Peter Rabbit', 20.00, 50, 4);


-- =================================================
-- Update a record in a table
-- Update the address of a customer
UPDATE Customers
SET address = '16 Sunrise Terrace'
WHERE customer_id = 1;


-- =================================================
-- Delete a record from a table
-- Delete a product (e.g., 'Socks') from Products
DELETE FROM Products
WHERE product_name = 'Socks';


-- =================================================
-- Order data by a specific value
-- List all products ordered by price (highest first)
SELECT product_name, price, stock
FROM Products
ORDER BY price DESC;


-- =================================================
-- Calculate data based on values from tables
-- Total number of products in each order
SELECT o.order_id, SUM(od.quantity) AS total_items
FROM Orders o
JOIN OrderDetails od ON o.order_id = od.order_id
GROUP BY o.order_id
ORDER BY o.order_id;

-- =================================================
-- Filtering data based on a specific value
-- Show all products in category_id = 1
SELECT *
FROM Products
WHERE category_id = 1;


-- =================================================
-- Query to display all products in a specific order along with customer information and quantity

SELECT o.order_id, c.first_name, c.last_name, p.product_name, od.quantity
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN OrderDetails od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
ORDER BY o.order_id;