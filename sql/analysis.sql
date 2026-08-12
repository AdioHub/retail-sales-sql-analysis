-- =========================================================
-- Retail Sales Analysis
-- PostgreSQL
-- =========================================================

-- 1. Overall business KPIs
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(sales), 2) AS average_order_value,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pct
FROM retail_sales;

-- 2. Revenue by region
SELECT
    region,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit
FROM retail_sales
GROUP BY region
ORDER BY revenue DESC;

-- 3. Revenue by category
SELECT
    category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- 4. Top 5 products by revenue
SELECT
    product,
    category,
    ROUND(SUM(sales), 2) AS revenue,
    SUM(quantity) AS units_sold
FROM retail_sales
GROUP BY product, category
ORDER BY revenue DESC
LIMIT 5;

-- 5. Top 10 customers by revenue
SELECT
    customer_id,
    COUNT(*) AS orders,
    ROUND(SUM(sales), 2) AS total_revenue
FROM retail_sales
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;

-- 6. Monthly sales trend
SELECT
    DATE_TRUNC('month', order_date)::date AS month,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit
FROM retail_sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- 7. Average order value by region
SELECT
    region,
    ROUND(AVG(sales), 2) AS average_order_value
FROM retail_sales
GROUP BY region
ORDER BY average_order_value DESC;

-- 8. Discount impact
SELECT
    discount_pct,
    COUNT(*) AS orders,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(AVG(profit), 2) AS avg_profit_per_order
FROM retail_sales
GROUP BY discount_pct
ORDER BY discount_pct;

-- 9. Rank products within each category
WITH product_performance AS (
    SELECT
        category,
        product,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY category, product
)
SELECT
    category,
    product,
    ROUND(revenue, 2) AS revenue,
    RANK() OVER (
        PARTITION BY category
        ORDER BY revenue DESC
    ) AS category_rank
FROM product_performance
ORDER BY category, category_rank;

-- 10. Customer segmentation by total spend
WITH customer_value AS (
    SELECT
        customer_id,
        SUM(sales) AS lifetime_value
    FROM retail_sales
    GROUP BY customer_id
)
SELECT
    customer_id,
    ROUND(lifetime_value, 2) AS lifetime_value,
    CASE
        WHEN lifetime_value >= 1500 THEN 'High Value'
        WHEN lifetime_value >= 800 THEN 'Medium Value'
        ELSE 'Standard'
    END AS customer_segment
FROM customer_value
ORDER BY lifetime_value DESC;

-- 11. Month-over-month revenue growth
WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', order_date)::date AS month,
        SUM(sales) AS revenue
    FROM retail_sales
    GROUP BY DATE_TRUNC('month', order_date)
),
growth AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS mom_growth_pct
FROM growth
ORDER BY month;

-- 12. Underperforming products by profit
SELECT
    product,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pct
FROM retail_sales
GROUP BY product
ORDER BY profit ASC;
