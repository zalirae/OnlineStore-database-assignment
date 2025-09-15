-- ==================================
-- Database : OnlineStore
-- ===================================

-- Create a new database for the online store
CREATE DATABASE OnlineStore;

-- Switch to using this database
USE OnlineStore;

-- =====================================
-- Table: Customers
-- Matches "Customer" entity in ERD
-- Each customer has a unique ID and related personal details
-- =====================================
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email     VARCHAR(100) UNIQUE NOT NULL,
    address  VARCHAR(250)
);

-- ======================================
-- Table: Categories
-- Matches "Categories" entity in ERD
-- Prevents repeating product categories in Products table
-- ======================================
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- ======================================
-- Table: Products
-- Matches "Product" entity in ERD
-- Each product belongs to a category (FK to Categories)
-- ======================================
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- ======================================
-- Table: Orders
-- Matches "Orders" entity in ERD
-- Each order is placed by a customer (FK to Customers)
-- ======================================
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- =======================================
-- Table: Payments
-- Matches "Payments" entity in ERD
-- Each payment is linked to a specific order (FK to Orders)
-- =======================================
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    method VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- ======================================
-- Table: OrderDetails
-- Junction table in ERD for M:N relationship between Orders and Products
-- Each record represents a product in an order with quantity
-- ======================================
CREATE TABLE OrderDetails (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- ======================================
-- Insert sample data into Customers
-- Demonstrates different users in the system
-- ======================================
INSERT INTO Customers (first_name, last_name, email, address) VALUES
('Sarah', 'Brown', 'sarahbrown@email.com', '10 Oak street'),
('Jack', 'Smith', 'jacksmith@email.com', '31 Cedar Road'),
('Margaret', 'Jones', 'margaret@emai.com', '20 Sand Street'),
('Andrew', 'Morrison', 'andrewb@email.com', '6 Crest Street'),
('Jenny', 'James', 'jennyjames@email.com', '40 Kitchener Road');

-- ======================================
-- Insert sample data into Categories
-- Demonstrates product groupings
-- ======================================
INSERT INTO Categories (category_name) VALUES
('Clothing'),
('Accessories'),
('Homewares');

-- ======================================
-- Insert sample data into Products
-- Each product links to a category via category_id
-- ======================================
INSERT INTO Products (product_name, price, stock, category_id) VALUES
('Shoes', 50.00, 100, 2), -- Accessories
('Socks', 20.00, 50, 2), -- Accessories
('TShirt', 80.00, 50, 1), -- Clothing
('Dress', 150.00, 20, 1), -- Clothing
('Vase', 35.00, 10, 3), -- Homewares
('Picture Frame', 80.00, 5, 3), -- Homewares
('Shorts', 50.00, 50, 1), -- Clothing
('Rug', 200.00, 10, 3), -- Homewares
('Hat', 40.00, 20, 2);  -- Accessories

-- =====================================
-- Insert sample data into Orders
-- Each order belongs to a customer
-- =====================================
INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2025-05-10', 'Pending'),
(2, '2025-12-03', 'Shipped'),
(3, '2025-09-06', 'Shipped'),
(4, '2025-03-27', 'Delivered'),
(5, '2025-11-30', 'Pending');

-- =====================================
-- Insert sample data into Payments
-- Each payment links to an order
-- =====================================
INSERT INTO Payments (order_id, payment_date, amount, method) VALUES
(1, '2025-05-10', 80.00, 'Credit Card'),
(2, '2025-12-03', 200.00, 'Credit Card'),
(3, '2025-09-06', 40.00, 'Debit Card'),
(4, '2025-03-27', 315.00, 'PayPal'),
(5, '2025-11-30', 255.00, 'Debit Card');

-- =====================================
-- Insert sample data into OrderDetails
-- Junction table showing which products belong to each order
-- =====================================
INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES
(1,3,1), -- Sarah bought 1 TShirt
(3,2,2), -- Margaret bought Shoes and Dress
(2,3,1), -- Jack bought 1 Hat
(4,4,3), -- Andrew bought 1 Rug, 1 Picture Frame and 1 Vase
(5,5,4); -- Jenny bought 1 Vase, 1 Dress, 1 Socks and 1 Shoes

