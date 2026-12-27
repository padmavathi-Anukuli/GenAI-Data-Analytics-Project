-- Gen AI Data Analyst Project: Sales Analysis
-- TEMPLATE: Update table and column names to match your actual dataset.
-- Example expected table: sales
-- Example columns: order_id, order_date, customer_id, product,
-- category, region, quantity, unit_price, unit_cost

-- 1. Preview the data
SELECT *
FROM sales
LIMIT 10;

-- 2. Total orders, units sold, revenue, cost and profit
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    SUM(quantity * unit_price) AS total_revenue,
    SUM(quantity * unit_cost) AS total_cost,
    SUM(quantity * (unit_price - unit_cost)) AS total_profit
FROM sales;

-- 3. Monthly revenue and profit
SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(quantity * unit_price) AS revenue,
    SUM(quantity * (unit_price - unit_cost)) AS profit
FROM sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- 4. Revenue and profit by product category
SELECT
    category,
    SUM(quantity * unit_price) AS revenue,
    SUM(quantity * (unit_price - unit_cost)) AS profit
FROM sales
GROUP BY category
ORDER BY revenue DESC;

-- 5. Revenue by region
SELECT
    region,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY region
ORDER BY revenue DESC;

-- 6. Top 10 products by revenue
SELECT
    product,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 10;

-- 7. Average order value
SELECT
    SUM(quantity * unit_price) / NULLIF(COUNT(DISTINCT order_id), 0) AS average_order_value
FROM sales;

-- 8. Monthly order count
SELECT
    DATE_TRUNC('month', order_date) AS month,
    COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

-- IMPORTANT:
-- These are starter examples, not verified answers to your assignment's
-- 12 business questions. Match the table/column names and SQL dialect
-- to your dataset and project brief before submission.
