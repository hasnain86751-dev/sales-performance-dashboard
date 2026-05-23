CREATE DATABASE SALES_PROJECT;
USE SALES_PROJECT;

USE sales_project;

CREATE TABLE sales_performance_dataset1 (
    Order_ID INT,
    Date DATE,
    Customer_Name VARCHAR(50),
    Region VARCHAR(50),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Quantity INT,
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2)
);
SELECT * FROM sales_performance_dataset1;

SELECT * FROM sales_performance_dataset1
limit 10;

SELECT sum(SALES)AS TOTAL_SALES
FROM sales_performance_dataset1;

SELECT sum(Profit)AS TOTAL_PROFIT
FROM sales_performance_dataset1;

SELECT Product,
SUM(Sales) AS Total_Sales
FROM sales_performance_dataset1
GROUP BY Product
ORDER BY Total_Sales DESC;

SELECT Region,
SUM(Sales) AS Regional_Sales
FROM sales_performance_dataset1
GROUP BY Region
ORDER BY Regional_Sales DESC;

SELECT MONTH(Date) AS Month,
SUM(Sales) AS Revenue
FROM sales_performance_dataset1
GROUP BY MONTH(Date)
ORDER BY Month;

SELECT Product,
SUM(Profit) AS Total_Profit
FROM sales_performance_dataset1
GROUP BY Product
ORDER BY Total_Profit DESC;

SELECT Customer_Name,
SUM(Sales) AS Customer_Spending
FROM sales_performance_dataset1
GROUP BY Customer_Name
ORDER BY Customer_Spending DESC
LIMIT 5;

SELECT AVG(Sales) AS Average_Sales
FROM sales_performance_dataset1;

