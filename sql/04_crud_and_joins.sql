-- ============================================================================
-- CRUD OPERATIONS, ALL JOINS, SUBQUERIES, CTEs & WINDOW FUNCTIONS
-- ============================================================================
USE ecommerce_db;

-- 1. CRUD OPERATIONS
INSERT INTO products (sku, product_name, category_id, price, stock_qty)
VALUES ('SKU-ACC-007', 'USB-C Fast Charger 65W', 1, 1999.00, 100);

SELECT product_id, sku, product_name, price, stock_qty
FROM products
WHERE price BETWEEN 1000 AND 20000
ORDER BY price ASC;

UPDATE products
SET price = 1799.00, stock_qty = stock_qty + 20
WHERE sku = 'SKU-ACC-007';

DELETE FROM products
WHERE sku = 'SKU-ACC-007';

-- 2. ALL TYPES OF JOINS
-- INNER JOIN
SELECT o.order_id, c.first_name, p.payment_method, p.amount_paid
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_status = 'SUCCESS';

-- LEFT JOIN
SELECT p.sku, p.product_name, COALESCE(SUM(oi.quantity), 0) AS units_ordered
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name;

-- RIGHT JOIN
SELECT cat.category_name, p.product_name
FROM products p
RIGHT JOIN categories cat ON p.category_id = cat.category_id;

-- SELF JOIN (Category Hierarchy)
SELECT sub.category_name AS subcategory, par.category_name AS parent_category
FROM categories sub
LEFT JOIN categories par ON sub.parent_category_id = par.category_id;

-- CROSS JOIN
SELECT c.first_name, cat.category_name
FROM customers c
CROSS JOIN categories cat
LIMIT 12;

-- 3. SUBQUERIES, CTEs & WINDOW FUNCTIONS
SELECT product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);

WITH ProductRevenue AS (
    SELECT
        p.product_name,
        cat.category_name,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS revenue
    FROM products p
    JOIN categories cat ON p.category_id = cat.category_id
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, cat.category_name
)
SELECT
    category_name,
    product_name,
    revenue,
    RANK() OVER (PARTITION BY category_name ORDER BY revenue DESC) AS category_rank
FROM ProductRevenue;
