USE demand_forecasting;

DESCRIBE demand_sales;

SELECT * FROM demand_sales
LIMIT 10;

-- 1. Total number of sales records
SELECT COUNT(*) AS total_records
FROM demand_sales;

-- 2. Total sales quantity
SELECT SUM(sales) AS total_sales
FROM demand_sales;

-- 3. Average daily sales
SELECT AVG(sales) AS average_sales
FROM demand_sales;

SELECT
    YEAR(date) AS sales_year,
    MONTH(date) AS sales_month,
    SUM(sales) AS total_sales
FROM demand_sales
GROUP BY YEAR(date), MONTH(date)
ORDER BY sales_year, sales_month;


SELECT @@secure_file_priv;