-- SUPERSTORE SALES & PROFITABILITY ANALYSIS
-- SQLite | Reconstructed portfolio queries (December 2026)
-- Recreated from the dashboard and descriptions of prior result exports;
-- not a verbatim recovery of the original SQL. Verify against actual data.
--
-- SETUP: Open retail_project.db in DB Browser for SQLite. Run the first
-- two queries to inspect the schema. The remaining queries assume a table
-- named superstore containing the cleaned CSV with the headers mapped below.
-- If necessary, import the cleaned CSV into a new database as superstore,
-- or change the table and source column names in the temporary view.
-- Run the view statement once per connection before the analysis queries.
-- No permanent tables or original records are modified.

-- 01. Inspect available tables and source schema
SELECT name, type FROM sqlite_master
WHERE type IN ('table', 'view') AND name NOT LIKE 'sqlite_%'
ORDER BY name;

PRAGMA table_info('superstore');

-- 02. Standardize names for analysis (assumed CSV headers)
CREATE TEMP VIEW IF NOT EXISTS portfolio_order_lines AS
SELECT
    s."Row ID" AS row_id,
    s."Order ID" AS order_id,
    s."Year Ordered" AS order_year,
    s."Month Ordered" AS order_month,
    s."Customer ID" AS customer_id,
    s."Customer Name" AS customer_name,
    s."Category" AS category,
    s."Product Name" AS product_name,
    s."Region" AS region,
    s."State" AS state,
    CAST(s."Sales" AS REAL) AS sales,
    CAST(s."Profit" AS REAL) AS profit,
    CAST(s."Discount" AS REAL) AS discount
FROM superstore AS s;

-- 03. Validate row grain and check required values
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT row_id) AS distinct_row_ids,
       COUNT(*) - COUNT(row_id) AS missing_row_ids,
       COUNT(*) - COUNT(order_id) AS missing_order_ids,
       COUNT(*) - COUNT(sales) AS missing_sales,
       COUNT(*) - COUNT(profit) AS missing_profit,
       COUNT(*) - COUNT(discount) AS missing_discounts
FROM portfolio_order_lines;

SELECT row_id, COUNT(*) AS occurrences
FROM portfolio_order_lines
WHERE row_id IS NOT NULL
GROUP BY row_id HAVING COUNT(*) > 1;

SELECT row_id, order_id, sales, discount
FROM portfolio_order_lines
WHERE sales < 0 OR discount < 0 OR discount > 1;

-- 04. Executive KPIs: compare to Tableau with all filters reset.
-- Dashboard benchmarks (rounded): $2,297,201 sales; $286,398 profit;
-- 12.47% margin; 5,009 distinct orders.
SELECT ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
       COUNT(DISTINCT order_id) AS total_orders
FROM portfolio_order_lines;

-- 05. Sales-based category ranking (category_rank.csv candidate)
WITH category_totals AS (
    SELECT category AS Category, SUM(sales) AS sales, SUM(profit) AS profit
    FROM portfolio_order_lines GROUP BY category
)
SELECT Category, ROUND(sales, 2) AS total_sales,
       ROUND(profit, 2) AS total_profit,
       RANK() OVER (ORDER BY sales DESC) AS category_rank
FROM category_totals ORDER BY category_rank, Category;

-- 06. Profit-based category ranking (category_profit_ranking.csv candidate)
WITH category_totals AS (
    SELECT category AS Category, SUM(sales) AS sales, SUM(profit) AS profit
    FROM portfolio_order_lines GROUP BY category
)
SELECT Category, ROUND(sales, 2) AS total_sales,
       ROUND(profit, 2) AS total_profit,
       ROUND(100.0 * profit / NULLIF(sales, 0), 2) AS profit_margin_pct,
       RANK() OVER (ORDER BY profit DESC) AS profit_rank
FROM category_totals ORDER BY profit_rank, Category;

-- 07. Customer ranking by sales (customer_ranking.csv candidate)
-- Group by customer ID as well as name to avoid merging different customers.
WITH customer_totals AS (
    SELECT customer_id, customer_name, SUM(sales) AS sales,
           SUM(profit) AS profit, COUNT(DISTINCT order_id) AS orders
    FROM portfolio_order_lines GROUP BY customer_id, customer_name
)
SELECT customer_id, customer_name, ROUND(sales, 2) AS total_sales,
       ROUND(profit, 2) AS total_profit, orders AS total_orders,
       RANK() OVER (ORDER BY sales DESC) AS customer_rank
FROM customer_totals ORDER BY customer_rank, customer_id;

-- 08. Monthly trend by year (monthly_sales_trend.csv candidate)
-- Handles month numbers, abbreviated month names and full English names.
WITH normalized_months AS (
    SELECT order_year, sales, profit, order_id,
           CASE LOWER(SUBSTR(TRIM(CAST(order_month AS TEXT)), 1, 3))
               WHEN 'jan' THEN 1 WHEN 'feb' THEN 2 WHEN 'mar' THEN 3
               WHEN 'apr' THEN 4 WHEN 'may' THEN 5 WHEN 'jun' THEN 6
               WHEN 'jul' THEN 7 WHEN 'aug' THEN 8 WHEN 'sep' THEN 9
               WHEN 'oct' THEN 10 WHEN 'nov' THEN 11 WHEN 'dec' THEN 12
               ELSE CAST(order_month AS INTEGER)
           END AS month_number
    FROM portfolio_order_lines
), monthly AS (
    SELECT order_year, month_number, SUM(sales) AS sales,
           SUM(profit) AS profit, COUNT(DISTINCT order_id) AS orders
    FROM normalized_months
    WHERE month_number BETWEEN 1 AND 12 AND order_year IS NOT NULL
    GROUP BY order_year, month_number
)
SELECT order_year, month_number,
       ROUND(sales, 2) AS total_sales, ROUND(profit, 2) AS total_profit,
       orders AS total_orders,
       ROUND(100.0 * (sales - LAG(sales) OVER (ORDER BY order_year, month_number)) /
           NULLIF(LAG(sales) OVER (ORDER BY order_year, month_number), 0), 2)
           AS change_vs_previous_observed_month_pct
FROM monthly ORDER BY order_year, month_number;

-- 09. Top five products per category by profit
-- Based on the visible columns of results/top_products_per_category.csv.
WITH product_totals AS (
    SELECT category AS Category, product_name AS Product_Name,
           SUM(sales) AS sales, SUM(profit) AS profit
    FROM portfolio_order_lines GROUP BY category, product_name
), ranked_products AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY Category ORDER BY profit DESC, Product_Name
    ) AS product_rank
    FROM product_totals
)
SELECT Category, Product_Name, ROUND(sales, 2) AS total_sales,
       ROUND(profit, 2) AS total_profit, product_rank
FROM ranked_products WHERE product_rank <= 5
ORDER BY Category, product_rank;

-- 10. Regional performance and share of total sales
WITH region_totals AS (
    SELECT region, SUM(sales) AS sales, SUM(profit) AS profit,
           COUNT(DISTINCT order_id) AS orders
    FROM portfolio_order_lines GROUP BY region
)
SELECT region, ROUND(sales, 2) AS total_sales,
       ROUND(profit, 2) AS total_profit, orders AS total_orders,
       ROUND(100.0 * sales / NULLIF(SUM(sales) OVER (), 0), 2) AS sales_share_pct,
       ROUND(100.0 * profit / NULLIF(sales, 0), 2) AS profit_margin_pct
FROM region_totals ORDER BY sales DESC;

-- 11. State-level performance for dashboard map
SELECT state, ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
       COUNT(DISTINCT order_id) AS total_orders
FROM portfolio_order_lines GROUP BY state ORDER BY total_sales DESC;

-- 12. Discount analysis: compare profitability and loss frequency by rate.
-- Discounts are fractions (0.20 means 20%); never sum discount percentages.
SELECT ROUND(discount * 100, 2) AS discount_pct,
       COUNT(*) AS transaction_lines,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       ROUND(100.0 * SUM(profit) / NULLIF(SUM(sales), 0), 2) AS profit_margin_pct,
       ROUND(100.0 * SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) /
             NULLIF(COUNT(profit), 0), 2) AS loss_line_pct
FROM portfolio_order_lines WHERE discount BETWEEN 0 AND 1
GROUP BY ROUND(discount * 100, 2) ORDER BY discount_pct;
