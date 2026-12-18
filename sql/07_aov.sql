USE RetailDB
GO 

-- GOAL :- Finding the (average order value ) basically it tells you how much you earned from one order 
-- formula :- AOV = total revenue / unique invoices 

SELECT 
	SUM(Revenue)                                   AS Total_Revenue,
	COUNT(DISTINCT Invoice)                        AS Invoices,          
	SUM(Revenue)/COUNT(DISTINCT Invoice)           AS aov
FROM dbo.sales_clean
GO 

-- AOV for the top 5 countries 
SELECT TOP 5
    Country,
	SUM(Revenue)                                   AS Total_Revenue,
	COUNT(DISTINCT Invoice)                        AS Invoices,          
	SUM(Revenue)/COUNT(DISTINCT Invoice)           AS aov
FROM dbo.sales_clean
GROUP BY Country
ORDER BY SUM(Revenue) DESC