use RetailDB
GO 

-- GOAL :- Total Revenue , Unique Invoices , Unique Customer 
SELECT 
SUM(Revenue)               AS Total_Revenue,
COUNT(DISTINCT Invoice )  AS Unique_Invoices,
COUNT(DISTINCT CustomerID)AS Unique_Customer
FROM dbo.sales_clean
