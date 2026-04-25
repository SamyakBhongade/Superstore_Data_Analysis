-- SELECT DATABASE --
USE superstore;

-- Overall Business KPIs --
SELECT
    ROUND(SUM(sales), 2)                              AS total_revenue,
    ROUND(SUM(profit), 2)                             AS total_profit,
    ROUND(AVG(profit_margin), 2)                      AS avg_profit_margin_pct,
    COUNT(DISTINCT order_id)                          AS total_orders,
    COUNT(DISTINCT customer_id)                       AS total_customers,
    ROUND(SUM(sales) / COUNT(DISTINCT order_id), 2)   AS avg_order_value
FROM orders;

-- Revenue & Profit by Year (YoY Growth) --
SELECT
    order_year,
    ROUND(SUM(sales), 2)                              AS revenue,
    ROUND(SUM(profit), 2)                             AS profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 2)        AS margin_pct
FROM orders
GROUP BY order_year
ORDER BY order_year;

-- Monthly Revenue Trend (2017) --
SELECT
    order_month,
    ROUND(SUM(sales), 2)   AS monthly_revenue,
    ROUND(SUM(profit), 2)  AS monthly_profit
FROM orders
WHERE order_year = 2017
GROUP BY order_month
ORDER BY order_month;

-- Sales & Profit by Region --
SELECT
    c.region,
    ROUND(SUM(o.sales), 2)                         AS total_sales,
    ROUND(SUM(o.profit), 2)                        AS total_profit,
    ROUND(SUM(o.profit) * 100.0 / SUM(o.sales), 2) AS margin_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.region
ORDER BY total_sales DESC;

-- Sales & Profit by Category --
SELECT
    p.category,
    ROUND(SUM(o.sales), 2)                         AS total_sales,
    ROUND(SUM(o.profit), 2)                        AS total_profit,
    ROUND(SUM(o.profit) * 100.0 / SUM(o.sales), 2) AS margin_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Top 10 Sub-Categories by Revenue --
SELECT
    p.sub_category,
    ROUND(SUM(o.sales), 2)  AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- Loss-Making Sub-Categories --
SELECT
    p.sub_category,
    ROUND(SUM(o.sales), 2)  AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.sub_category
HAVING total_profit < 0
ORDER BY total_profit ASC;

-- Top 10 Customers by Revenue --
SELECT
    c.customer_name,
    c.segment,
    c.region,
    ROUND(SUM(o.sales), 2)         AS total_revenue,
    ROUND(SUM(o.profit), 2)        AS total_profit,
    COUNT(DISTINCT o.order_id)     AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.segment, c.region
ORDER BY total_revenue DESC
LIMIT 10;

-- Revenue by Customer Segment --
SELECT
    c.segment,
    ROUND(SUM(o.sales), 2)         AS total_revenue,
    COUNT(DISTINCT o.order_id)     AS total_orders,
    ROUND(AVG(o.sales), 2)         AS avg_order_value
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY total_revenue DESC;
 
-- Avg Shipping Days by Ship Mode --
SELECT
    ship_mode,
    ROUND(AVG(ship_days), 1) AS avg_ship_days,
    COUNT(*)                 AS total_orders
FROM orders
GROUP BY ship_mode
ORDER BY avg_ship_days;
 
-- Discount Impact on Profit Margin --
SELECT
    CASE
        WHEN discount = 0    THEN '0% (No Discount)'
        WHEN discount <= 0.2 THEN '1–20%'
        WHEN discount <= 0.4 THEN '21–40%'
        ELSE '> 40%'
    END                              AS discount_bucket,
    COUNT(*)                         AS orders,
    ROUND(AVG(profit_margin), 2)     AS avg_profit_margin_pct,
    ROUND(SUM(sales), 2)             AS total_sales
FROM orders
GROUP BY discount_bucket
ORDER BY avg_profit_margin_pct DESC;