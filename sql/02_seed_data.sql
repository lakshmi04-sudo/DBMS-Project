-- ============================================================================
-- SEED DATA (INSERT)
-- ============================================================================
USE ecommerce_db;

INSERT INTO customers (first_name, last_name, email, phone, city) VALUES
('Aarav', 'Sharma', 'aarav.sharma@mail.com', '9876543210', 'Delhi'),
('Priya', 'Patel', 'priya.patel@mail.com', '9876543211', 'Mumbai'),
('Rohan', 'Verma', 'rohan.verma@mail.com', '9876543212', 'Bengaluru'),
('Ananya', 'Iyer', 'ananya.iyer@mail.com', '9876543213', 'Chennai'),
('Kabir', 'Singh', 'kabir.singh@mail.com', '9876543214', 'Jaipur');

INSERT INTO categories (category_name, parent_category_id) VALUES
('Electronics', NULL),
('Fashion', NULL),
('Home & Kitchen', NULL),
('Smartphones', 1),
('Laptops', 1),
('Men Footwear', 2);

INSERT INTO products (sku, product_name, category_id, price, stock_qty) VALUES
('SKU-PHN-001', 'Pixel Pro Smartphone', 4, 69999.00, 25),
('SKU-LAP-002', 'UltraBook 14 Laptop', 5, 84999.00, 15),
('SKU-ELC-003', 'Noise-Canceling Headphones', 1, 12999.00, 40),
('SKU-FSH-004', 'Running Sneakers', 6, 3999.00, 60),
('SKU-HOM-005', 'Air Fryer 5L', 3, 5499.00, 30),
('SKU-PHN-006', 'Budget 5G Phone', 4, 15999.00, 50);

INSERT INTO orders (customer_id, status, shipping_address, total_amount) VALUES
(1, 'DELIVERED', 'Connaught Place, New Delhi', 82998.00),
(2, 'SHIPPED', 'Bandra West, Mumbai', 84999.00),
(3, 'PAID', 'Indiranagar, Bengaluru', 9498.00),
(1, 'PENDING', 'Connaught Place, New Delhi', 3999.00),
(4, 'CANCELLED', 'Adyar, Chennai', 12999.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 69999.00),
(1, 3, 1, 12999.00),
(2, 2, 1, 84999.00),
(3, 4, 1, 3999.00),
(3, 5, 1, 5499.00),
(4, 4, 1, 3999.00),
(5, 3, 1, 12999.00);

INSERT INTO payments (order_id, payment_method, payment_status, amount_paid) VALUES
(1, 'UPI', 'SUCCESS', 82998.00),
(2, 'CARD', 'SUCCESS', 84999.00),
(3, 'NETBANKING', 'SUCCESS', 9498.00),
(5, 'CARD', 'REFUNDED', 12999.00);

INSERT INTO reviews (product_id, customer_id, rating, comment) VALUES
(1, 1, 5, 'Excellent camera and battery life.'),
(3, 1, 4, 'Great noise cancellation, slightly snug.'),
(2, 2, 5, 'Blazing fast and lightweight.'),
(4, 3, 4, 'Very comfortable for daily jogging.');
