USE ecommerce_project;
GO
-- Change the path below to where the CSV is on your computer
BULK INSERT ecommerce_sales
FROM 'C:\path\to\project\data\cleaned\cleaned_ecommerce_sales.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', KEEPNULLS, CODEPAGE = '65001');


-- 1. Total number of rows --
SELECT COUNT(*) AS total_rows
FROM dbo.ecommerce_sales;

-- 2. Check duplicate Order_ID values --
SELECT Order_ID, COUNT(*) AS duplicate_count
FROM dbo.ecommerce_sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- 3. Check missing values --
SELECT
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN Sales_Amount IS NULL THEN 1 ELSE 0 END) AS missing_sales_amount,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS missing_profit,
    SUM(CASE WHEN State IS NULL THEN 1 ELSE 0 END) AS missing_state
FROM dbo.ecommerce_sales;

-- 4. Check date range --
SELECT
    MIN(Order_Date) AS earliest_order_date,
    MAX(Order_Date) AS latest_order_date
FROM dbo.ecommerce_sales;
 