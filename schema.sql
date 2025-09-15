-- ==================================
-- Database : OnlineStore
-- ===================================

-- Create a new database for the online store
CREATE DATABASE OnlineStore;


-- =====================================
-- Table: Customers
-- Matches "Customer" entity in ERD
-- Each customer has a unique ID and related personal details
-- =====================================
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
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
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- ======================================
-- Table: Products
-- Matches "Product" entity in ERD
-- Each product belongs to a category (FK to Categories)
-- ======================================
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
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
    order_id SERIAL PRIMARY KEY,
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
    payment_id SERIAL PRIMARY KEY,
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

