use ecommerce_project;

--= KPIs --

SELECT
  ROUND(SUM(Sales_Amount), 2)   AS total_sales,
  ROUND(SUM(Profit), 2)         AS total_profit,
  COUNT(DISTINCT Order_ID)      AS total_orders,
  ROUND(AVG(Discount) * 100, 2) AS avg_discount_pct,
  SUM(Quantity)                 AS total_quantity
FROM ecommerce_sales;

--= Business insights --

-- 1. Sales by State
SELECT State, ROUND(SUM(Sales_Amount), 2) AS total_sales
FROM ecommerce_sales
GROUP BY State
ORDER BY total_sales DESC;

-- 2. Sales by Product Category
SELECT Product_Category, ROUND(SUM(Sales_Amount), 2) AS total_sales
FROM ecommerce_sales
GROUP BY Product_Category
ORDER BY total_sales DESC;

-- 3. Top 10 Products by Sales
SELECT TOP 10 Product_Name, ROUND(SUM(Sales_Amount), 2) AS total_sales
FROM ecommerce_sales
GROUP BY Product_Name
ORDER BY total_sales DESC;

-- 4. Most popular Payment Mode
SELECT Payment_Mode,
       COUNT(*) AS total_orders,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM ecommerce_sales), 2) AS pct_of_orders
FROM ecommerce_sales
GROUP BY Payment_Mode
ORDER BY total_orders DESC;

-- 5. Profit by Product Category
SELECT Product_Category,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(100.0 * SUM(Profit) / SUM(Sales_Amount), 2) AS profit_margin_pct
FROM ecommerce_sales
GROUP BY Product_Category
ORDER BY total_profit DESC;

-- 6. Monthly Sales Trend
SELECT FORMAT(Order_Date, 'yyyy-MM') AS year_month,
       ROUND(SUM(Sales_Amount), 2)   AS monthly_sales
FROM ecommerce_sales
GROUP BY FORMAT(Order_Date, 'yyyy-MM')
ORDER BY year_month;

