-- ============================================================================
-- INDEXING & VIEWS
-- ============================================================================
USE ecommerce_db;

-- INDEXES
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_orders_customer_status ON orders(customer_id, status);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_order ON payments(order_id);

-- Verify Index Usage
EXPLAIN SELECT * FROM orders WHERE customer_id = 1 AND status = 'DELIVERED';

-- VIEW 1: Detailed Order Invoice View
CREATE OR REPLACE VIEW vw_order_invoice AS
SELECT
    o.order_id,
    o.order_date,
    o.status AS order_status,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    p.sku,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

-- VIEW 2: Product Performance Summary
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    cat.category_name,
    p.price,
    p.stock_qty,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.sku, p.product_name, cat.category_name, p.price, p.stock_qty;

-- VIEW 3: Customer Lifetime Value (CLV)
CREATE OR REPLACE VIEW vw_customer_lifetime_value AS
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(CASE WHEN o.status IN ('PAID', 'SHIPPED', 'DELIVERED') THEN o.total_amount ELSE 0 END), 0.00) AS lifetime_spend
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.city;
