USE RetailDB
GO 

-- GOAL :- Finding the customer with more than one invoices.

-- step 1:- count unique customer invoices 

WITH customer_order AS (
	SELECT 
		CustomerID AS CustomerID ,
		COUNT (DISTINCT Invoice) AS order_count
	FROM dbo.sales_clean 
	WHERE  CustomerID IS NOT NULL
	GROUP BY CustomerID
)

-- step 2:- how many customer has two or more order 
SELECT 
	COUNT(*) AS total_customers,
	SUM(CASE WHEN order_count >= 2 THEN 1 ELSE 0 END ) AS repeat_customers,
	ROUND(SUM(CASE WHEN order_count >= 2 THEN 1 ELSE 0 END )*100.0/COUNT(*),2) as repeat_rate_pct
FROM customer_order