-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Data Validation & Quality Checks
-- =====================================================

USE ecommerce_sales;


-- =====================================================
-- 1. Check row counts for all tables
-- =====================================================

SELECT 'regions' AS table_name, COUNT(*) AS row_count
FROM regions

UNION ALL

SELECT 'customers', COUNT(*)
FROM customers

UNION ALL

SELECT 'products', COUNT(*)
FROM products

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items;


-- =====================================================
-- 2. Check NULL values in important columns
-- =====================================================

SELECT
    COUNT(*) AS total_products,
    COUNT(product_id) AS product_ids,
    COUNT(product_name) AS product_names,
    COUNT(category) AS categories,
    COUNT(price) AS prices,
    COUNT(cost_price) AS cost_prices
FROM products;


-- =====================================================
-- 3. Check order status distribution
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;


-- =====================================================
-- 4. Check order date range
-- =====================================================

SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM orders;


-- =====================================================
-- 5. Check products with missing cost price
-- =====================================================

SELECT
    COUNT(*) AS products_without_cost
FROM products
WHERE cost_price IS NULL;


-- =====================================================
-- 6. Check invalid product prices
-- =====================================================

SELECT
    COUNT(*) AS invalid_price_count
FROM products
WHERE price IS NULL
   OR price <= 0;


-- =====================================================
-- 7. Check invalid quantities
-- =====================================================

SELECT
    COUNT(*) AS invalid_quantity_count
FROM order_items
WHERE quantity IS NULL
   OR quantity <= 0;


-- =====================================================
-- 8. Check duplicate product IDs
-- =====================================================

SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 9. Final cost-price validation
-- =====================================================

SELECT
    COUNT(*) AS total_products,
    COUNT(cost_price) AS products_with_cost,
    COUNT(*) - COUNT(cost_price) AS products_without_cost
FROM products;