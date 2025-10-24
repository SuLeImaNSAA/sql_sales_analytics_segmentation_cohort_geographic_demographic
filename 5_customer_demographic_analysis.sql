SELECT
	gender,
	CASE
		WHEN age BETWEEN 18 AND 30 THEN '18-30'
		WHEN age BETWEEN 31 AND 60 THEN '31-60'
		ELSE '60+'
	END AS age_group,
	occupation,
	COUNT(DISTINCT orderkey) AS total_orders,
	SUM(netprice) AS total_revenue,
	SUM(profit) AS total_profit,
	ROUND(((SUM(profit) / SUM(netprice))::numeric) * 100, 2) AS gross_margin_percentage
FROM cleaned_sales_view 
GROUP BY gender, age_group, occupation
ORDER BY total_profit DESC

