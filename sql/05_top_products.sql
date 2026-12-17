USE RetailDB;
GO 

-- GOAL :- 

SELECT TOP 10
   StockCode,
   MAX(Description)    AS Descriptions,         -- PROVIDE ONE DESCRIPTION FOR EACH  CODE 
   SUM(Revenue)        AS Total_Revenue,
   SUM(Quantity)       AS Total_quantity
FROM dbo.sales_clean
GROUP BY StockCode
ORDER BY Total_quantity DESC

GO 


-- GOAL :- REAL PRODUCT CODES USUALLY START WITH A DIGIT (LIKE 851123A)
--         LIST THE CODES THAT DO NOT START WITH A DIGIT 


SELECT
    StockCode,
    MAX(Description)  AS description,
    SUM(Revenue)      AS total_revenue,
    COUNT(*)          AS row_count
FROM dbo.sales_clean
WHERE StockCode NOT LIKE '[0-9]%'
GROUP BY StockCode
ORDER BY total_revenue DESC;
GO


-- GOAL :- REMOVING THE NON PRODUCTS CODES USING THE WHERE CLAUSE AND ONLY SHOWING THE TOP 10 PRODUCTS 

SELECT TOP 10
   StockCode,
   MAX(Description)  AS description,
   SUM(Revenue)      AS Total_Revenue,
   SUM(Quantity)     AS Total_Quantity
FROM dbo.sales_clean
WHERE StockCode NOT IN (
    'M', 'DOT', 'POST', 'C2', 'AMAZONFEE', 'B', 'ADJUST', 'ADJUST2',
    'BANK CHARGES', 'D', 'S', 'TEST001', 'TEST002'
)
AND StockCode NOT LIKE 'gift[_]%'
GROUP BY StockCode
ORDER BY Total_Revenue DESC;
GO 