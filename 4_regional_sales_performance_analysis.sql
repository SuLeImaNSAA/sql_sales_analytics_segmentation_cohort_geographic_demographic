SELECT
    country,
    state,
    city,
    COUNT(DISTINCT orderkey) AS total_orders,
    SUM(netprice) AS total_revenue,
    SUM(profit) AS total_profit,
    ROUND(CAST((SUM(profit) / SUM(netprice)) * 100 AS NUMERIC), 2) AS gross_margin_percentage,
    ROUND(CAST(AVG(delivery_delay_days) AS NUMERIC), 1) AS avg_delivery_days
FROM cleaned_sales_view
GROUP BY country, state, city
ORDER BY total_revenue DESC
