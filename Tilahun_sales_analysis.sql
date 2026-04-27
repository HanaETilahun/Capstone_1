/*QUESTION 1: Total Revenue + Date Range*/
use sample_sales
SELECT DISTINCT State 
FROM store_locations;
DESCRIBE products;
DESCRIBE inventory_categories;
DESCRIBE inventory_subcategories;
DESCRIBE online_sales;
USE sample_sales;

-- Capstone 1 Sales Analysis
-- Assigned Region: South
-- South states used: Florida, South Carolina, Texas


-- 1. Total revenue overall for South + date range

SELECT 
    SUM(Sale_Amount) AS total_revenue,
    MIN(Transaction_Date) AS start_date,
    MAX(Transaction_Date) AS end_date
FROM store_sales ss
JOIN store_locations sl
    ON ss.Store_ID = sl.StoreId
WHERE sl.State IN ('Florida', 'South Carolina', 'Texas');


-- 2. Month-by-month revenue for South

SELECT 
    YEAR(ss.Transaction_Date) AS sales_year,
    MONTH(ss.Transaction_Date) AS sales_month,
    SUM(ss.Sale_Amount) AS monthly_revenue
FROM store_sales ss
JOIN store_locations sl
    ON ss.Store_ID = sl.StoreId
WHERE sl.State IN ('Florida', 'South Carolina', 'Texas')
GROUP BY sales_year, sales_month
ORDER BY sales_year, sales_month;


-- 3. Total revenue by South state

SELECT 
    sl.State,
    SUM(ss.Sale_Amount) AS total_revenue
FROM store_sales ss
JOIN store_locations sl
    ON ss.Store_ID = sl.StoreId
WHERE sl.State IN ('Florida', 'South Carolina', 'Texas')
GROUP BY sl.State
ORDER BY total_revenue DESC;


-- 4. Transactions per month and average transaction size by product category

SELECT 
    YEAR(ss.Transaction_Date) AS sales_year,
    MONTH(ss.Transaction_Date) AS sales_month,
    ic.Category,
    COUNT(ss.id) AS number_of_transactions,
    AVG(ss.Sale_Amount) AS average_transaction_size,
    SUM(ss.Sale_Amount) AS total_revenue
FROM store_sales ss
JOIN store_locations sl
    ON ss.Store_ID = sl.StoreId
JOIN products p
    ON ss.Prod_Num = p.ProdNum
JOIN inventory_categories ic
    ON p.Categoryid = ic.Categoryid
WHERE sl.State IN ('Florida', 'South Carolina', 'Texas')
GROUP BY sales_year, sales_month, ic.Category
ORDER BY sales_year, sales_month, total_revenue DESC;


-- 5. Ranking of in-store sales performance by store location in South

SELECT 
    sl.StoreLocation,
    sl.State,
    SUM(ss.Sale_Amount) AS total_sales,
    RANK() OVER (ORDER BY SUM(ss.Sale_Amount) DESC) AS sales_rank
FROM store_sales ss
JOIN store_locations sl
    ON ss.Store_ID = sl.StoreId
WHERE sl.State IN ('Florida', 'South Carolina', 'Texas')
GROUP BY sl.StoreLocation, sl.State
ORDER BY sales_rank;


-- 6. Recommendation
-- Recommendation:
-- Based on the sales analysis, EmporiUm should focus sales attention on the highest-performing
-- South state and store locations. These areas are already generating strong revenue, so adding
-- more inventory, promotions, and customer engagement can help increase sales next quarter.
-- Lower-performing locations should also be reviewed to understand if they need better marketing,
-- product selection, or customer support.