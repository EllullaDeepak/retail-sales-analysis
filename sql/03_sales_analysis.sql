-- 03_sales_analysis.sql
-- Sales and profit by category, region, state, product, segment, ship mode and time.
-- Source: superstore_cleaned. Each row is an order line, so count orders with
-- COUNT(DISTINCT "Order ID"), not COUNT(*).
-- 2026 includes orders dated after 2026-11-24, so treat it as a partial year.

-- 1. Overall sales performance
SELECT
    COUNT(*) AS total_transaction_lines,
    COUNT(DISTINCT "Order ID") AS total_orders,
    COUNT(DISTINCT "Customer ID") AS total_customers,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Sales), 2) AS avg_line_item_sales,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS overall_profit_margin_percentage
FROM superstore_cleaned;

-- 2. Sales and profit by category
SELECT
    Category,
    COUNT(*) AS transaction_lines,
    COUNT(DISTINCT "Order ID") AS orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Category
ORDER BY total_sales DESC;

-- 3. Sales and profit by sub-category
SELECT
    Category,
    "Sub-Category",
    COUNT(*) AS transaction_lines,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Category, "Sub-Category"
ORDER BY total_sales DESC;

-- 4. Regional sales performance
SELECT
    Region,
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Region
ORDER BY total_sales DESC;

-- 5. State-level sales performance
SELECT
    "State/Province",
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY "State/Province"
ORDER BY total_sales DESC
LIMIT 20;

-- 6. Top 20 products by sales
SELECT
    "Product ID",
    "Product Name",
    Category,
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_cleaned
GROUP BY "Product ID", "Product Name", Category, "Sub-Category"
ORDER BY total_sales DESC
LIMIT 20;

-- 7. Top 20 products by profit
SELECT
    "Product ID",
    "Product Name",
    Category,
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_cleaned
GROUP BY "Product ID", "Product Name", Category, "Sub-Category"
ORDER BY total_profit DESC
LIMIT 20;

-- 8. Bottom 20 products by profit
SELECT
    "Product ID",
    "Product Name",
    Category,
    "Sub-Category",
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_cleaned
GROUP BY "Product ID", "Product Name", Category, "Sub-Category"
ORDER BY total_profit ASC
LIMIT 20;

-- 9. Sales and profit by customer segment
SELECT
    Segment,
    COUNT(DISTINCT "Customer ID") AS total_customers,
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Segment
ORDER BY total_sales DESC;

-- 10. Sales performance by shipping mode
SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Sales), 2) AS avg_line_item_sales,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;

-- 11. Yearly sales and profit trends
SELECT
    strftime('%Y', "Order Date") AS order_year,
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY strftime('%Y', "Order Date")
ORDER BY order_year;

-- 12. Monthly sales and profit trends
SELECT
    strftime('%Y-%m', "Order Date") AS order_month,
    COUNT(DISTINCT "Order ID") AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_cleaned
GROUP BY strftime('%Y-%m', "Order Date")
ORDER BY order_month;

-- 13. Month-of-year sales summary
-- Combines the same calendar month across all years.
SELECT
    strftime('%m', "Order Date") AS month_number,
    CASE strftime('%m', "Order Date")
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END AS month_name,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_cleaned
GROUP BY strftime('%m', "Order Date")
ORDER BY month_number;

-- 14. Discount impact on sales and profit
SELECT
    Discount,
    COUNT(*) AS transaction_lines,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Profit), 2) AS avg_profit_per_line,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS profit_margin_percentage
FROM superstore_cleaned
GROUP BY Discount
ORDER BY Discount;

-- 15. Loss-making transaction line analysis
SELECT
    COUNT(*) AS loss_making_transaction_lines,
    ROUND(SUM(Sales), 2) AS sales_from_loss_lines,
    ROUND(SUM(Profit), 2) AS total_loss,
    ROUND(AVG(Profit), 2) AS avg_loss_per_line
FROM superstore_cleaned
WHERE Profit < 0;

-- 16. Final sales performance summary
SELECT
    COUNT(*) AS total_transaction_lines,
    COUNT(DISTINCT "Order ID") AS total_orders,
    COUNT(DISTINCT "Customer ID") AS total_customers,
    COUNT(DISTINCT "Product ID") AS unique_products,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / NULLIF(SUM(Sales), 0), 2)
        AS overall_profit_margin_percentage,
    SUM(CASE WHEN Profit < 0 THEN 1 ELSE 0 END)
        AS loss_making_transaction_lines
FROM superstore_cleaned;
