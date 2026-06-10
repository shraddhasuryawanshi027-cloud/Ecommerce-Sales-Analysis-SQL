CREATE DATABASE ecommerce;
USE ecommerce;
USE ecommerce;
SELECT COUNT(*) AS total_records
FROM SampleSuperstore;
SELECT *
FROM SampleSuperstore
LIMIT 10;
DESCRIBE SampleSuperstore;
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM SampleSuperstore;
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM SampleSuperstore;
SELECT Region,
ROUND(SUM(Sales),2) AS Sales
FROM SampleSuperstore
GROUP BY Region
ORDER BY Sales DESC;
SELECT Category,
ROUND(SUM(Sales),2) AS Sales
FROM SampleSuperstore
GROUP BY Category
ORDER BY Sales DESC;
SELECT `Customer Name`,
ROUND(SUM(Sales),2) AS Revenue
FROM SampleSuperstore
GROUP BY `Customer Name`
ORDER BY Revenue DESC
LIMIT 10;
SELECT
`Customer Name`,
SUM(Sales) AS Revenue,
CASE
WHEN SUM(Sales) > 10000 THEN 'Gold'
WHEN SUM(Sales) > 5000 THEN 'Silver'
ELSE 'Bronze'
END AS Customer_Segment
FROM SampleSuperstore
GROUP BY `Customer Name`;
SHOW COLUMNS FROM SampleSuperstore;
SELECT ROUND(SUM(Sales),2) AS Total_Sales
FROM SampleSuperstore;
SELECT ROUND(SUM(Profit),2) AS Total_Profit
FROM SampleSuperstore;
SELECT SUM(Quantity) AS Total_Quantity
FROM SampleSuperstore;
SELECT
`Sub-Category`,
ROUND(SUM(Sales),2) AS Sales
FROM SampleSuperstore
GROUP BY `Sub-Category`
ORDER BY Sales DESC
LIMIT 10;
SELECT
Region,
ROUND(SUM(Sales),2) AS Sales,
RANK() OVER(
ORDER BY SUM(Sales) DESC
) AS Sales_Rank
FROM SampleSuperstore
GROUP BY Region;
SELECT
Category,
ROUND(AVG(Profit),2) AS Avg_Profit
FROM SampleSuperstore
GROUP BY Category;