USE RetailDB
GO 

-- GOAL :- Convert two queries into Views and save them in the database: Monthly Revenue and Product Revenue

-- step 1:- VIEW 1 Monthly revenue 

CREATE VIEW dbo.vw_monthly_revenue AS 
	SELECT 
		EOMONTH(InvoiceDate) AS month_end,
		SUM(Revenue) AS Revenue,
		COUNT(DISTINCT Invoice) AS Invoice
	FROM dbo.sales_clean
	GROUP BY EOMONTH(InvoiceDate);

GO

-- step 2:- VIEW 2 revenue per real product (non-product codes removed)

CREATE VIEW vw_product_revenue AS 
	SELECT 
		StockCode,
		MAX(Description) AS descriptions,
		SUM(Revenue) AS total_revenue,
		SUM(Quantity) as quantity
	FROM dbo.sales_clean
	WHERE StockCode NOT IN (
		'M', 'DOT', 'POST', 'C2', 'AMAZONFEE', 'B', 'ADJUST', 'ADJUST2',
		'BANK CHARGES', 'D', 'S', 'TEST001', 'TEST002'
	) 
	AND StockCode NOT LIKE 'gift[_]%'
	GROUP BY StockCode;
GO

-- step 3 :- use the views like normal table 
SELECT *
FROM dbo.vw_monthly_revenue
ORDER BY month_end;

SELECT TOP 10 * 
FROM dbo.vw_product_revenue 
ORDER BY total_revenue DESC;
GO