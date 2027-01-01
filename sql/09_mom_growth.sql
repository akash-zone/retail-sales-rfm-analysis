USE RetailDB
GO 

-- Goal :- finding out month over month growth , 
-- Calculate the percentage increase or decrease in revenue for each month compared to the previous month.

-- step 1 :- Mnontly Revenue 

WITH monthly as (
	SELECT 
		EOMONTH(InvoiceDate) AS month_end,
		SUM(Revenue) AS revenue
	FROM dbo.sales_clean
	GROUP BY (EOMONTH(InvoiceDate))
)
-- step 2 :- compare each month with the previous month using LAG

SELECT 
	month_end,
	revenue,
	LAG(revenue) OVER (ORDER BY month_end) AS prev_month_revenue,
	ROUND((revenue-LAG(Revenue) OVER (ORDER BY month_end))*100.0/LAG(Revenue) OVER (ORDER BY month_end),2) AS mom_growth_pct
FROM monthly
ORDER BY (month_end)
GO
