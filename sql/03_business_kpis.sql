-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Business KPIs
-- =====================================================

USE ecommerce_sales;


-- =====================================================
-- 1. Overall Sales KPIs
-- =====================================================

SELECT
    COUNT(DISTINCT o.order_id) AS total_completed_orders,

    COUNT(DISTINCT o.customer_id) AS total_customers,

    SUM(oi.quantity) AS total_units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS total_revenue,

    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed';


-- =====================================================
-- 2. Monthly Revenue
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


-- =====================================================
-- 3. Order Status Distribution
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS order_count,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage

FROM orders

GROUP BY order_status

ORDER BY order_count DESC;