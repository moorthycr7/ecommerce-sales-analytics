-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Customer Analysis
-- =====================================================

USE ecommerce_sales;


-- =====================================================
-- 1. Top 10 Customers by Revenue
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    r.region_name,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity) AS units_purchased,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM customers c

JOIN regions r
    ON c.region_id = r.region_id

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name,
    c.city,
    r.region_name

ORDER BY revenue DESC

LIMIT 10;


-- =====================================================
-- 2. Customer Order Frequency
-- =====================================================

SELECT
    order_count,
    COUNT(*) AS customer_count

FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count

    FROM orders

    WHERE order_status = 'Completed'

    GROUP BY customer_id
) AS customer_orders

GROUP BY order_count

ORDER BY order_count;


-- =====================================================
-- 3. Customer Revenue Summary
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,

    COUNT(DISTINCT o.order_id) AS completed_orders,

    SUM(oi.quantity) AS units_purchased,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Completed'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY revenue DESC;


-- =====================================================
-- 4. Customers with No Completed Orders
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    c.city

FROM customers c

LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.order_status = 'Completed'

WHERE o.order_id IS NULL

ORDER BY c.customer_id;