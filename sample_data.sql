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
(2, '2025-12-03', 40.00, 'Credit Card'),
(3, '2025-09-06', 40.00, 'Debit Card'),
(4, '2025-03-27', 315.00, 'PayPal'),
(5, '2025-11-30', 255.00, 'Debit Card');

-- =====================================
-- Insert sample data into OrderDetails
-- Junction table showing which products belong to each order
-- =====================================
INSERT INTO OrderDetails (order_id, product_id, quantity) VALUES
(1, 3, 1),  -- Sarah bought 1 TShirt
(2, 9, 1),  -- Jack bought 1 Hat
(3, 2, 2),  -- Margaret bought 2 Socks
(4, 8, 1),  -- Andrew bought 1 Rug
(4, 6, 1),  -- Andrew bought 1 Picture Frame
(4, 5, 1),  -- Andrew bought 1 Vase
(5, 5, 1),  -- Jenny bought 1 Vase
(5, 4, 1),  -- Jenny bought 1 Dress
(5, 2, 1),  -- Jenny bought 1 Socks
(5, 1, 1);  -- Jenny bought 1 Shoes