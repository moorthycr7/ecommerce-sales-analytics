-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Sales Analysis
-- =====================================================

USE ecommerce_sales;


-- =====================================================
-- 1. Top 10 Products by Revenue
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(oi.quantity) AS units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Completed'

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY revenue DESC

LIMIT 10;


-- =====================================================
-- 2. Sales Performance by Category
-- =====================================================

SELECT
    p.category,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity) AS units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Completed'

GROUP BY p.category

ORDER BY revenue DESC;


-- =====================================================
-- 3. Sales Performance by Region
-- =====================================================

SELECT
    r.region_name,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity) AS units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

JOIN customers c
    ON o.customer_id = c.customer_id

JOIN regions r
    ON c.region_id = r.region_id

WHERE o.order_status = 'Completed'

GROUP BY r.region_name

ORDER BY revenue DESC;


-- =====================================================
-- 4. Monthly Sales Trend
-- =====================================================

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity) AS units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')

ORDER BY order_month;