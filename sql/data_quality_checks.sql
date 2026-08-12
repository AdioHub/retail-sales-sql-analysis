-- Basic data-quality checks

-- 1. Check for duplicate order IDs
SELECT order_id, COUNT(*) AS duplicate_count
FROM retail_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 2. Check for missing critical values
SELECT
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customers,
    COUNT(*) FILTER (WHERE product IS NULL) AS missing_products,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales
FROM retail_sales;

-- 3. Validate sales calculation
SELECT *
FROM retail_sales
WHERE ABS(
    sales - (unit_price * quantity * (1 - discount_pct / 100.0))
) > 0.02;

-- 4. Check for negative or zero quantities
SELECT *
FROM retail_sales
WHERE quantity <= 0;

-- 5. Check unexpected region values
SELECT DISTINCT region
FROM retail_sales
ORDER BY region;
