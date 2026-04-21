USE sales_project;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    order_id INT,
    order_date DATE,
    region VARCHAR(50),
    category VARCHAR(50),
    product VARCHAR(50),
    sales INT,
    profit INT
);

SHOW tables;

INSERT INTO sales (order_id, order_date, region, category, product, sales, profit)
VALUES 
(1, '2023-01-10', 'West', 'Technology', 'Laptop', 50000, 8000),
(2, '2023-01-12', 'East', 'Furniture', 'Chair', 10000, 2000),
(3, '2023-02-05', 'South', 'Office Supplies', 'Pen', 2000, 500),
(4, '2023-02-20', 'West', 'Technology', 'Phone', 30000, 6000),
(5, '2023-03-15', 'Central', 'Furniture', 'Table', 20000, 3000),
(6, '2023-03-18', 'East', 'Technology', 'Tablet', 25000, 4000);

SELECT*FROM sales;

SELECT 
    SUM(sales) AS total_revenue, 
    SUM(profit) AS total_profit 
FROM sales;
SELECT 
    category, 
    SUM(profit) AS category_profit
FROM sales
GROUP BY category
ORDER BY category_profit DESC;
SELECT 
    region, 
    SUM(sales) AS regional_sales
FROM sales
GROUP BY region
ORDER BY regional_sales DESC
LIMIT 1;

SELECT 
    category, 
    SUM(sales) AS total_sales, 
    SUM(profit) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_percent
FROM sales
GROUP BY category
ORDER BY profit_margin_percent DESC;

