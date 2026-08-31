-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Profitability Analysis
-- =====================================================

USE ecommerce_sales;


-- =====================================================
-- 1. Overall Revenue, Cost, Profit & Margin
-- =====================================================

SELECT
    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS total_revenue,

    ROUND(
        SUM(oi.quantity * p.cost_price),
        2
    ) AS total_cost,

    ROUND(
        SUM(oi.quantity * oi.unit_price)
        - SUM(oi.quantity * p.cost_price),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(oi.quantity * oi.unit_price)
            - SUM(oi.quantity * p.cost_price)
        )
        / SUM(oi.quantity * oi.unit_price) * 100,
        2
    ) AS profit_margin_percentage

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Completed';


-- =====================================================
-- 2. Profitability by Category
-- =====================================================

SELECT
    p.category,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue,

    ROUND(
        SUM(oi.quantity * p.cost_price),
        2
    ) AS cost,

    ROUND(
        SUM(oi.quantity * oi.unit_price)
        - SUM(oi.quantity * p.cost_price),
        2
    ) AS profit,

    ROUND(
        (
            SUM(oi.quantity * oi.unit_price)
            - SUM(oi.quantity * p.cost_price)
        )
        / SUM(oi.quantity * oi.unit_price) * 100,
        2
    ) AS profit_margin_percentage

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

JOIN products p
    ON oi.product_id = p.product_id

WHERE o.order_status = 'Completed'

GROUP BY p.category

ORDER BY profit DESC;


-- =====================================================
-- 3. Top 10 Products by Profit
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,

    SUM(oi.quantity) AS units_sold,

    ROUND(
        SUM(oi.quantity * oi.unit_price),
        2
    ) AS revenue,

    ROUND(
        SUM(oi.quantity * p.cost_price),
        2
    ) AS cost,

    ROUND(
        SUM(oi.quantity * oi.unit_price)
        - SUM(oi.quantity * p.cost_price),
        2
    ) AS profit,

    ROUND(
        (
            SUM(oi.quantity * oi.unit_price)
            - SUM(oi.quantity * p.cost_price)
        )
        / SUM(oi.quantity * oi.unit_price) * 100,
        2
    ) AS profit_margin_percentage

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

ORDER BY profit DESC

LIMIT 10;


-- =====================================================
-- 4. Highest Margin Products
-- =====================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,

    ROUND(
        AVG(
            (oi.unit_price - p.cost_price)
            / oi.unit_price * 100
        ),
        2
    ) AS average_profit_margin_percentage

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

ORDER BY average_profit_margin_percentage DESC

LIMIT 10;