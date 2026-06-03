CREATE DATABASE customer_segmentation;
USE customer_segmentation;
SELECT * 
FROM customer_data;
SELECT COUNT(*)
FROM customer_data;
SELECT *
FROM customer_data
LIMIT 10;
SELECT ID, Income, Education
FROM customer_data
WHERE Income > 50000;
SELECT ID, Income
FROM customer_data
ORDER BY Income DESC;
SELECT Education,
       COUNT(*) AS Total_Customers
FROM customer_data
GROUP BY Education;
SELECT SUM(MntWines) AS Total_Wine_Sales
FROM customer_data;
SELECT AVG(Income) AS Average_Income
FROM customer_data;
SELECT ID, Income
FROM customer_data
WHERE Income >
(
    SELECT AVG(Income)
    FROM customer_data
);
CREATE VIEW HighIncomeCustomers AS
SELECT ID, Income, Education
FROM customer_data
WHERE Income > 50000;
SELECT *
FROM HighIncomeCustomers;
CREATE TABLE customer_profile AS
SELECT
    ID,
    Education,
    Marital_Status,
    Income
FROM customer_data; 
SELECT c.ID,
       c.Year_Birth,
       p.Education,
       p.Income
FROM customer_data c
INNER JOIN customer_profile p
ON c.ID = p.ID;
SELECT c.ID,
       c.Year_Birth,
       p.Education,
       p.Income
FROM customer_data c
LEFT JOIN customer_profile p
ON c.ID = p.ID;
SELECT c.ID,
       c.Year_Birth,
       p.Education,
       p.Income
FROM customer_data c
RIGHT JOIN customer_profile p
ON c.ID = p.ID;