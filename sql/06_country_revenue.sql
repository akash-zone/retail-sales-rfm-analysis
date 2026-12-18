USE RetailDB;
GO 

-- GOAL :- finding the total revenue , distinct invoices and distinct customer id for each country 

SELECT 
    Country,
	SUM(Revenue)                                   AS Total_Revenue,
	COUNT(DISTINCT Invoice)                        AS Invoices,
	COUNT(DISTINCT CustomerID)                     AS Customers,
	ROUND(SUM(Revenue)*100.0/SUM(SUM(Revenue)) OVER (),2) AS Revenue_pct
FROM dbo.sales_clean
GROUP BY Country
ORDER BY Total_Revenue DESC
GO 

