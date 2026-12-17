USE RetailDB ;
GO

-- Goal :- Finding the total monthly revenue per month.

SELECT 
  EOMONTH(InvoiceDate)     AS month_end,
  SUM(Revenue)             AS monthly_revenue,
  COUNT(DISTINCT Invoice)  AS invoices
FROM dbo.sales_clean
GROUP BY EOMONTH(InvoiceDate)
ORDER BY month_end 
GO